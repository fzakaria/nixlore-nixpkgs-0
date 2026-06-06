From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.tensorrt: Init 10.16.1
Date: Sat, 06 Jun 2026 22:24:16 +0000
Message-ID: <528565.c4640626184@nixpkgs.nixlore.dev>
In-Reply-To: <528565@nixpkgs.nixlore.dev>
References: <528565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528565#issuecomment-4640626184
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized this change (alone) should maybe be in cuda-legacy?

I guess for this change to make sense, we'd also want to change the default version from 10.14.1 -> 10.16.1. Should I do that?

---

I've also got the manifests for TensorRT 11.0.0 here: https://github.com/elliotberman/nixpkgs/pull/1 (base is this PR). There were some URL changes which I've incorporated in the helper.bash

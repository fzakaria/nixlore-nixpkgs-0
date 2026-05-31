From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] various: migrate to by-name
Date: Sun, 31 May 2026 03:20:39 +0000
Message-ID: <519079.c4585572325@nixpkgs.nixlore.dev>
In-Reply-To: <519079@nixpkgs.nixlore.dev>
References: <519079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519079#issuecomment-4585572325
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For `qmediathekview` when I tried to change the sha256 hash, it is fetching a different src, which fails to build so leaving it as is for this pr. @dotlambda

Looks like I didn't update the hash when bumping to 0.2.1. Fixed by https://github.com/NixOS/nixpkgs/pull/526207.

From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: make the package updateable by nixpkgs-update
Date: Sun, 20 Sep 2026 19:03:48 +0000
Message-ID: <565284.rc4057787372@nixpkgs.nixlore.dev>
In-Reply-To: <565284.rc4057644914@nixpkgs.nixlore.dev>
References: <565284@nixpkgs.nixlore.dev> <565284.rc4057644914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565284#discussion_r4057787372
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/update.sh b/pkgs/by-name/gv/gvisor/update.sh

Okay and why exactly do we have to build without Bazel if that is the officially supported way to build gvisor? There is `buildBazelPackage` in nixpkgs.

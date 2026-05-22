From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-annex-remote-dbx: switch to pyproject
Date: Fri, 22 May 2026 12:59:55 +0000
Message-ID: <522850.rc3288512254@nixpkgs.nixlore.dev>
In-Reply-To: <522850.patch.feeefe497dd1@nixpkgs.nixlore.dev>
References: <522850@nixpkgs.nixlore.dev> <522850.patch.feeefe497dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522850#discussion_r3288512254
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

We should move that to use `python3Packages` directly into the derivation, as it will help moving it to `by-name` later on 🤔

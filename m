From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hatch-vcs: use finalAttrs
Date: Sat, 03 Oct 2026 01:00:36 +0000
Message-ID: <569631.rc4171020371@nixpkgs.nixlore.dev>
In-Reply-To: <569631.patch.8e47db2f938b@nixpkgs.nixlore.dev>
References: <569631@nixpkgs.nixlore.dev> <569631.patch.8e47db2f938b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569631#discussion_r4171020371
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatch-vcs/default.nix b/pkgs/development/python-modules/hatch-vcs/default.nix
> @@ -8,17 +8,16 @@
>    setuptools-scm,
>  
>    doCheck ? false, # `gitMinimal` for tests depends on Rust, which depends on LLVM, which depends on `hatch-vcs`. So, disable tests by default to easily break the cycle.

(e.g. here)

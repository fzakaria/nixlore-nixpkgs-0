From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Sun, 03 May 2026 11:38:24 +0000
Message-ID: <452306.rc3178050975@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.1ba36147a8db@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.1ba36147a8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r3178050975
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -497,7 +497,7 @@ makeScopeWithSplicing' {
>            libclang = flangLibclang;
>          };
>          flangRt = callPackage ./flang-rt {
> -          flang-unwrapped = flangUnwrapped;
> +          buildFlang = buildLlvmPackages.flang-unwrapped;

Would be good for this commit to have a bit more explanation.

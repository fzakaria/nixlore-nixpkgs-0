From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Sat, 06 Dec 2025 20:36:27 +0000
Message-ID: <468378.rc2595431172@nixpkgs.nixlore.dev>
In-Reply-To: <468378.patch.baf97485d9bf@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.patch.baf97485d9bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2595431172
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/common-let.nix b/pkgs/development/compilers/llvm/common/common-let.nix
> @@ -12,14 +12,9 @@ rec {
> [...]
> -      ++
> -        # Contributions after June 1st, 2024 are only licensed under asl20 and
> -        # llvm-exception: https://github.com/llvm/llvm-project/pull/92394
> -        lib.optionals (lib.versionAtLeast release_version "19") [
> -          asl20
> -          llvm-exception
> -        ];
> +      # Contributions after June 1st, 2024 are only licensed under asl20 and

Tangential but this comment was and is very misleading. The relevant info is that, since 19, there is asl20-only code, requiring acceptance of both licenses. Which one of those applies for new contributions is irrelevant.

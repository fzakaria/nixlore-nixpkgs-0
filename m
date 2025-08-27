From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_31: init at 2.31.0
Date: Wed, 27 Aug 2025 20:57:54 +0000
Message-ID: <437584.rc2305285897@nixpkgs.nixlore.dev>
In-Reply-To: <437584.patch.fe134e42fff5@nixpkgs.nixlore.dev>
References: <437584@nixpkgs.nixlore.dev> <437584.patch.fe134e42fff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437584#discussion_r2305285897
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/src/libfetchers-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libfetchers-tests/package.nix
> @@ -46,6 +47,7 @@ mkMesonExecutable (finalAttrs: {
>        run =
>          runCommand "${finalAttrs.pname}-run"
>            {
> +            nativeBuildInputs = [ writableTmpDirAsHomeHook ];

This is a smaller version of https://github.com/NixOS/nix/pull/13370 (it could be applied more broadly, but I only applied it as failures demanded.)

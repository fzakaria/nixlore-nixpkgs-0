From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixtamal:_1.8.2_=E2=86=92_1.9.0?=
Date: Sun, 12 Jul 2026 20:26:16 +0000
Message-ID: <540464.rc3567058228@nixpkgs.nixlore.dev>
In-Reply-To: <540464.patch.83c8b087be21@nixpkgs.nixlore.dev>
References: <540464@nixpkgs.nixlore.dev> <540464.patch.83c8b087be21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540464#discussion_r3567058228
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -107,6 +106,8 @@ ocamlPackages.buildDunePackage (finalAttrs: {
>         --libdir="$lib/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib" \
>         nixtamal
>  
> +    cp -r "$src/meta" "$src/ncl" "$(find "$data/share" -mindepth 1 -maxdepth 1 -type d)"

can you document what this does and why the `find` is needed?

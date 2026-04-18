From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emmylua_{check,ls}: 0.21.0 -> 0.22.0
Date: Sat, 18 Apr 2026 14:21:45 +0000
Message-ID: <511154.rc3105306869@nixpkgs.nixlore.dev>
In-Reply-To: <511154.patch.d9e0579ece0d@nixpkgs.nixlore.dev>
References: <511154@nixpkgs.nixlore.dev> <511154.patch.d9e0579ece0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511154#discussion_r3105306869
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emmylua-doc-cli/package.nix b/pkgs/by-name/em/emmylua-doc-cli/package.nix
> @@ -1,12 +1,13 @@
> [...]
> +  emmylua-ls,
>    rustPlatform,
>    versionCheckHook,
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "emmylua_doc_cli";
> -  version = "0.22.0";
> +  version = emmylua-ls.version;

ditto

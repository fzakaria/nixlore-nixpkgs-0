From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colibri2: init at 0.6
Date: Thu, 30 Jul 2026 08:34:19 +0000
Message-ID: <535648.rc3681224056@nixpkgs.nixlore.dev>
In-Reply-To: <535648.patch.2ed2f3cd6c38@nixpkgs.nixlore.dev>
References: <535648@nixpkgs.nixlore.dev> <535648.patch.2ed2f3cd6c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535648#discussion_r3681224056
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/trace/default.nix b/pkgs/development/ocaml-modules/trace/default.nix
> @@ -1,25 +1,30 @@
> [...]
>  
> -  minimalOCamlVersion = "4.07";
> +  __structuredAttrs = true;
>  
> -  src = fetchurl {
> -    url = "https://github.com/c-cube/ocaml-trace/releases/download/v${version}/trace-${version}.tbz";
> -    hash = "sha256-l0NvWPGBd1WR+b50WXEYfptuCUjda8MlZ/o5YngRNIg=";
> +  minimalOCamlVersion = "4.08";

This redundant line can be removed.

From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.32 -> 3.2.34
Date: Sat, 03 Oct 2026 15:36:39 +0000
Message-ID: <564893.rc4173756261@nixpkgs.nixlore.dev>
In-Reply-To: <564893.rc4164204265@nixpkgs.nixlore.dev>
References: <564893@nixpkgs.nixlore.dev> <564893.rc4164204265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564893#discussion_r4173756261
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
> @@ -31,12 +34,40 @@
> [...]
>  let
> -  sources = import ./sources.nix { inherit fetchurl; };
> +  fetchqq =
> +    {
> +      url,
> +      hash,
> +    }:
> +    runCommandLocal (baseNameOf url)

This is just some of my experience maintaining wpsoffice-cn. Both have a time-bound signature for the source url.

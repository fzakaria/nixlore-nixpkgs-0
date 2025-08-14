From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.9-1 -> 1.0.11-pre.3
Date: Thu, 14 Aug 2025 18:46:31 +0000
Message-ID: <425832.rc2277462866@nixpkgs.nixlore.dev>
In-Reply-To: <425832.patch.365a5808546f@nixpkgs.nixlore.dev>
References: <425832@nixpkgs.nixlore.dev> <425832.patch.365a5808546f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425832#discussion_r2277462866
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
> @@ -15,18 +15,18 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "fish-lsp";
> -  version = "1.0.9-1";
> +  version = "1.0.11-pre.3";

I assume we should not update to a pre-release.

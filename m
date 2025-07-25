From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lspx: init at 0.3.1
Date: Fri, 25 Jul 2025 05:16:51 +0000
Message-ID: <427318.rc2230158206@nixpkgs.nixlore.dev>
In-Reply-To: <427318.rc2226469210@nixpkgs.nixlore.dev>
References: <427318@nixpkgs.nixlore.dev> <427318.rc2226469210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427318#discussion_r2230158206
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lspx/package.nix b/pkgs/by-name/ls/lspx/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  makeWrapper,
> +  deno,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {

Thanks for the suggestion.  I'm not sure if this is the way to go, since `lspx` is not an `npm` package.

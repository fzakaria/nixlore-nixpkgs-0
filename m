From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: fix build
Date: Mon, 08 Dec 2025 04:54:05 +0000
Message-ID: <468683.rc2597033624@nixpkgs.nixlore.dev>
In-Reply-To: <468683.patch.cd6427db01db@nixpkgs.nixlore.dev>
References: <468683@nixpkgs.nixlore.dev> <468683.patch.cd6427db01db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468683#discussion_r2597033624
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
> @@ -20,12 +20,16 @@ let
> [...]
> +      .nix-everything.overrideSource
> +      (fetchFromGitHub {
> +        owner = "cachix";
> +        repo = "nix";
> +        rev = "devenv-${devenvNixVersion}";
> +        hash = "sha256-3+GHIYGg4U9XKUN4rg473frIVNn8YD06bjwxKS1IPrU=";
> +      })
> +    ).overrideAttrs

Its working! :+1:

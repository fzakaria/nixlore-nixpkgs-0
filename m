From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] c3nav: init at 39c3; nixos/c3nav: init
Date: Tue, 23 Jun 2026 20:03:34 +0000
Message-ID: <534671.rc3462593400@nixpkgs.nixlore.dev>
In-Reply-To: <534671.patch.ec0a0af8da38@nixpkgs.nixlore.dev>
References: <534671@nixpkgs.nixlore.dev> <534671.patch.ec0a0af8da38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534671#discussion_r3462593400
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c3/c3nav/package.nix b/pkgs/by-name/c3/c3nav/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    hash = "sha256-OOF635TkCUYsBQyfvo3twnyV25O3eyqs6Nd1mgSF1rg=";
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  nativeBuildInputs = [
> +    gettext
> +    (pythonPackages.python.withPackages (_: dependencies))

What sort of contraption is this? And why are we pulling dependencies out into the let block?

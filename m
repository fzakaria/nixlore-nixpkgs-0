From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] c3nav: init at 39c3; nixos/c3nav: init
Date: Thu, 02 Jul 2026 13:20:56 +0000
Message-ID: <534671.rc3513328829@nixpkgs.nixlore.dev>
In-Reply-To: <534671.rc3462593400@nixpkgs.nixlore.dev>
References: <534671@nixpkgs.nixlore.dev> <534671.rc3462593400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534671#discussion_r3513328829
X-GitHub-Login: SuperSandro2000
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

Since we need the dependencies to generate the translations it is a bit tricky but if upstream uses a pyproject.toml we can clean this up

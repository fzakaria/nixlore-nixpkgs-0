From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 15:35:44 +0000
Message-ID: <600199.rc4874884613@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.f4727d7ddfbe@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.f4727d7ddfbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4874884613
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153544.kl3vDM47lfXZEzP0cJb49K2VuPoZgMi6M7fN9BItqhM@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  pname = "dedalus";
> +  inherit version;
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "DedalusProject";
> +    repo = "dedalus";
> +    rev = "v${version}";

tag

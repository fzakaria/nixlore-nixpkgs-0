From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add hoymiles-wifi & ha-hoymiles-wifi packages
Date: Sat, 27 Dec 2025 21:37:02 +0000
Message-ID: <474630.rc2649337726@nixpkgs.nixlore.dev>
In-Reply-To: <474630.patch.3722b9248112@nixpkgs.nixlore.dev>
References: <474630@nixpkgs.nixlore.dev> <474630.patch.3722b9248112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474630#discussion_r2649337726
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hoymiles-wifi/default.nix b/pkgs/development/python-modules/hoymiles-wifi/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = pkgs.fetchFromGitHub {
> +    owner = "suaveolent";
> +    repo = "hoymiles-wifi";
> +    rev = "v" + version;
> +    hash = "sha256-lI6uEAXhzxQMz2jZ9oDLTnICOc0+ECbWK2MNuK/aUOw=";
> +  };
> +
> +  pyproject = true;

```suggestion
```

and not here.

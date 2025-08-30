From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.syne-tune: init at 0.14.2
Date: Sat, 30 Aug 2025 09:30:33 +0000
Message-ID: <438533.rc2311878212@nixpkgs.nixlore.dev>
In-Reply-To: <438533.patch.036b471cb6bc@nixpkgs.nixlore.dev>
References: <438533@nixpkgs.nixlore.dev> <438533.patch.036b471cb6bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438533#discussion_r2311878212
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syne-tune/default.nix b/pkgs/development/python-modules/syne-tune/default.nix
> @@ -0,0 +1,146 @@
> [...]
> +    repo = "syne-tune";
> +    tag = "v${version}";
> +    hash = "sha256-51QyfJ0XOcXTeE95YOhtUmhat23joaEYvUnk7hYfksY=";
> +  };
> +
> +  pythonRelaxDeps = [
> +    "numpy"
> +  ];

Nit: move right above `dependencies`.

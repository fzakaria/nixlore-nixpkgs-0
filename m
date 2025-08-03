From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sncli: init at 0.4.4
Date: Sun, 03 Aug 2025 22:22:50 +0000
Message-ID: <427228.rc2250157412@nixpkgs.nixlore.dev>
In-Reply-To: <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev> <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228#discussion_r2250157412
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simperium3/default.nix b/pkgs/development/python-modules/simperium3/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-eLgYa+GIaa1f2F6D3VDsK5StT0c9D22fneOYoQEU0Tc=";
> +  };
> +
> +  dependencies = [
> +    requests
> +  ];
> +
> +  build-system = [ setuptools ];

This should go before `dependencies`.

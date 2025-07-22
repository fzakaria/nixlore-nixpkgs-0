From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sncli: init at 0.4.4
Date: Tue, 22 Jul 2025 04:21:25 +0000
Message-ID: <427228.rc2221067465@nixpkgs.nixlore.dev>
In-Reply-To: <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev> <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228#discussion_r2221067465
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/sncli/package.nix b/pkgs/by-name/sn/sncli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "0.4.2";
> +  pyproject = true;
> +  build-system = [ python3Packages.setuptools ];
> +
> +  src = pkgs.fetchFromGitHub {
> +    owner = "insanum";
> +    repo = "sncli";
> +    rev = "befe46abf978e315472ade27e841c0a21fe6b467";

Don't use rev when tag is available.

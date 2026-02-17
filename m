From: "aaronsox" <aaronsox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xai-sdk: init at 1.11.0
Date: Tue, 17 Feb 2026 23:21:14 +0000
Message-ID: <489510.rc2819541242@nixpkgs.nixlore.dev>
In-Reply-To: <489510.rc2814972267@nixpkgs.nixlore.dev>
References: <489510@nixpkgs.nixlore.dev> <489510.rc2814972267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489510#discussion_r2819541242
X-GitHub-Login: aaronsox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xai-sdk/default.nix b/pkgs/development/python-modules/xai-sdk/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  build-system = [
> +    hatchling
> +    hatch-fancy-pypi-readme
> +    pythonRelaxDepsHook
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "grpcio"

thanks for confirm
This is needed until https://github.com/NixOS/nixpkgs/pull/489017 lands

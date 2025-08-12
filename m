From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Tue, 12 Aug 2025 04:24:18 +0000
Message-ID: <432872.rc2268541758@nixpkgs.nixlore.dev>
In-Reply-To: <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev> <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#discussion_r2268541758
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamdl/package.nix b/pkgs/by-name/ga/gamdl/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +  fetchPypi,
> +  construct,
> +  protobuf,
> +  pymp4,
> +  pywidevine,

Okay that is is my fault, I suggested to import then earlier, but we are in `pkgs/by-name`, so packages are actually in `python3Packages.[xxx]` (you dont need to import them, because you are already using `python3Packages`)

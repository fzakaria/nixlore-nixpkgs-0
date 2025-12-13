From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Sat, 13 Dec 2025 15:48:33 +0000
Message-ID: <449089.rc2616378443@nixpkgs.nixlore.dev>
In-Reply-To: <449089.patch.14e381d071d9@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.patch.14e381d071d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2616378443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
> @@ -2,48 +2,90 @@
> [...]
> +
> +  dependencies = with python3.pkgs; [
> +    sasmodels
> +    siphash24
>      bumps
> -    h5py
> -    lxml
> +    hatch-build-scripts

hatch-build-scripts is a build time only dependency.

From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxflat: fix build
Date: Sun, 02 Nov 2025 01:52:43 +0000
Message-ID: <457500.rc2484088258@nixpkgs.nixlore.dev>
In-Reply-To: <457500.rc2484052516@nixpkgs.nixlore.dev>
References: <457500@nixpkgs.nixlore.dev> <457500.rc2484052516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457500#discussion_r2484088258
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boxflat/package.nix b/pkgs/by-name/bo/boxflat/package.nix
> @@ -49,7 +49,8 @@ python3Packages.buildPythonPackage rec {
>      substituteInPlace requirements.txt \
>          --replace-fail "psutil==6.1.0" "psutil" \
>          --replace-fail "evdev==1.7.1" "evdev" \
> -        --replace-fail "pycairo==1.27.0" "pycairo"
> +        --replace-fail "pycairo==1.27.0" "pycairo" \
> +        --replace-fail "PyYAML==6.0.2" "PyYAML"
>    '';

is this a new added option? don't think I've seen it before

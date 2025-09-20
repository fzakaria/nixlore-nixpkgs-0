From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: init at 2.0.1-unstable-2025-09-26
Date: Sat, 20 Sep 2025 11:17:50 +0000
Message-ID: <432318.rc2365588779@nixpkgs.nixlore.dev>
In-Reply-To: <432318.rc2330159366@nixpkgs.nixlore.dev>
References: <432318@nixpkgs.nixlore.dev> <432318.rc2330159366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432318#discussion_r2365588779
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  build-system = [ python3Packages.setuptools ];
> +
> +  dependencies = with python3Packages; [
> +    colorama
> +    fusepy
> +    hatchling
> +    mock

Bumped the package to the latest revision now, `mock` has been replaced with `unittest.mock`, which is built-in.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: init at 2.0.1-unstable-2025-09-26
Date: Mon, 08 Sep 2025 12:52:57 +0000
Message-ID: <432318.rc2330159366@nixpkgs.nixlore.dev>
In-Reply-To: <432318.patch.2c40a3091b1e@nixpkgs.nixlore.dev>
References: <432318@nixpkgs.nixlore.dev> <432318.patch.2c40a3091b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432318#discussion_r2330159366
X-GitHub-Login: SuperSandro2000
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

hatchling is a build-system and mock a test tool.

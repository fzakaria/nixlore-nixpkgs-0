From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sat, 15 Nov 2025 09:59:50 +0000
Message-ID: <459868.rc2529743975@nixpkgs.nixlore.dev>
In-Reply-To: <459868.rc2529674548@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.rc2529674548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2529743975
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baballonia/package.nix b/pkgs/by-name/ba/baballonia/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  dotnetCorePackages,
> +  fetchFromGitHub,
> +  fetchurl,
> +}:
> +let
> +  internal = fetchurl {
> +    # This URL is weird but this is the primary source
> +    url = "http://217.154.52.44:7771/builds/trainer/1.0.0.0.zip";

Isn't it still used in the [fetch_internal.ps1](https://github.com/Project-Babble/Baballonia/blob/c848ff5c994f36155f66e2d8c17a8218351881f9/src/Baballonia.Desktop/fetch_internal.ps1#L2)? The file doesn't seem to have updated...

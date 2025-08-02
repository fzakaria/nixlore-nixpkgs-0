From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flux-local: init at 7.7.0
Date: Sat, 02 Aug 2025 11:44:11 +0000
Message-ID: <428662.rc2249220410@nixpkgs.nixlore.dev>
In-Reply-To: <428662.rc2234017132@nixpkgs.nixlore.dev>
References: <428662@nixpkgs.nixlore.dev> <428662.rc2234017132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428662#discussion_r2249220410
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flux-local/package.nix b/pkgs/by-name/fl/flux-local/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +python3Packages.buildPythonPackage rec {
> +  pname = "flux-local";
> +  version = "7.7.0";
> +  pyproject = true;
> +
> +  src = fetchgit {
> +    url = "https://github.com/allenporter/flux-local";
> +    rev = version;

It's the new standard in Nixpkgs.

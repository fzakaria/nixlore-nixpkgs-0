From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] globus-cli: init at 3.36.0
Date: Fri, 05 Sep 2025 16:12:27 +0000
Message-ID: <440141.rc2325503384@nixpkgs.nixlore.dev>
In-Reply-To: <440141.rc2323089496@nixpkgs.nixlore.dev>
References: <440141@nixpkgs.nixlore.dev> <440141.rc2323089496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440141#discussion_r2325503384
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globus-cli/package.nix b/pkgs/by-name/gl/globus-cli/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +    requests
> +    responses
> +    click
> +    jmespath
> +    ruamel-yaml

This is outside my area of expertise, can't help here.

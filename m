From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.croniter: 6.0.0 -> 6.2.4
Date: Mon, 20 Jul 2026 18:38:08 +0000
Message-ID: <529086.rc3616682615@nixpkgs.nixlore.dev>
In-Reply-To: <529086.rc3382190553@nixpkgs.nixlore.dev>
References: <529086@nixpkgs.nixlore.dev> <529086.rc3382190553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529086#discussion_r3616682615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
> @@ -1,43 +1,73 @@
> [...]
> -    python-dateutil
> -    pytz
> +  build-system = [
> +    hatchling
> +    packaging
> +    pathspec
> +    pluggy
> +    trove-classifiers

Than we don't need pluggy or pathspec.

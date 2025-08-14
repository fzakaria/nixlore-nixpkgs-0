From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyoprf: init at 0.7.1
Date: Thu, 14 Aug 2025 08:03:02 +0000
Message-ID: <432855.rc2275809111@nixpkgs.nixlore.dev>
In-Reply-To: <432855.patch.1631285382b4@nixpkgs.nixlore.dev>
References: <432855@nixpkgs.nixlore.dev> <432855.patch.1631285382b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432855#discussion_r2275809111
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyoprf/default.nix b/pkgs/development/python-modules/pyoprf/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pyoprf";
> +  pyproject = true;
> +
> +  inherit (liboprf)
> +    version
> +    src
> +    meta

same suggestion as https://github.com/NixOS/nixpkgs/pull/432987#discussion_r2268536706

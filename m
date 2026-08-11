From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygeosphere-warnings: init at 0.1.2
Date: Tue, 11 Aug 2026 04:03:48 +0000
Message-ID: <551282.rc3755150338@nixpkgs.nixlore.dev>
In-Reply-To: <551282.rc3754020136@nixpkgs.nixlore.dev>
References: <551282@nixpkgs.nixlore.dev> <551282.rc3754020136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551282#discussion_r3755150338
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygeosphere-warnings/default.nix b/pkgs/development/python-modules/pygeosphere-warnings/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "pygeosphere-warnings";
> +  version = "0.1.2";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.12";
> +

Done.

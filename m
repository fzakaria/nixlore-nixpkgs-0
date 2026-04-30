From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyscale: init at 0.3.2
Date: Thu, 30 Apr 2026 04:34:49 +0000
Message-ID: <514647.rc3165653566@nixpkgs.nixlore.dev>
In-Reply-To: <514647.patch.f7658bd2fbcf@nixpkgs.nixlore.dev>
References: <514647@nixpkgs.nixlore.dev> <514647.patch.f7658bd2fbcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514647#discussion_r3165653566
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyscale/default.nix b/pkgs/development/python-modules/cyscale/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  base58,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "cyscale";
> +  version = "0.3.2";
> +  pyproject = true;
> +

can you also set `__structuredAttrs = true;`?

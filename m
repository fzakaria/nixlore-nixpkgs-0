From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Sat, 27 Jun 2026 13:48:27 +0000
Message-ID: <535285.rc3486128179@nixpkgs.nixlore.dev>
In-Reply-To: <535285.patch.97581f4d142c@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.patch.97581f4d142c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3486128179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
> @@ -0,0 +1,188 @@
> [...]
> +    ":"
> +    "$out/${python.sitePackages}:${python.pkgs.makePythonPath finalAttrs.passthru.dependencies}"
> +  ];
> +
> +  disabledTestPaths = [
> +    # consider disabling these tests if test phase is taking excessively long
> +    # "tests/e2e/slow"
> +  ];

What are we going to do with that?

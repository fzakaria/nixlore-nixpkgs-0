From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean-cli: init at 1.0.233
Date: Fri, 13 Nov 2026 19:04:41 +0000
Message-ID: <582912.rc4567445556@nixpkgs.nixlore.dev>
In-Reply-To: <582912.patch.97a10fe85c23@nixpkgs.nixlore.dev>
References: <582912@nixpkgs.nixlore.dev> <582912.patch.97a10fe85c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582912#discussion_r4567445556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean-cli/package.nix b/pkgs/by-name/le/lean-cli/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    "test_lean_command_fails_when_lean_config_not_available"
> +    # A test helper that is collected as a test and returns a mock, which
> +    # pytest-asyncio's auto mode rejects.
> +    "test_get_logger"
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 ${modules-json} $out/${python3Packages.python.sitePackages}/lean/modules-1.14.json

Please derive the path from the download path

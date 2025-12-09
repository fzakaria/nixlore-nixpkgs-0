From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Tue, 09 Dec 2025 01:51:13 +0000
Message-ID: <469112.rc2600764217@nixpkgs.nixlore.dev>
In-Reply-To: <469112.patch.f95f5b2a4945@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev> <469112.patch.f95f5b2a4945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#discussion_r2600764217
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hddtemp.nix b/nixos/tests/hddtemp.nix
> @@ -0,0 +1,25 @@
> [...]
> +          "/dev/sdb"
> +        ];
> +        extraArgs = [ "--listen=127.0.0.1" ];
> +      };
> +    };
> +
> +  # system build-only test, nothing to actually run
> +  testScript = "";

How about we at least see if the machine can start up normally?

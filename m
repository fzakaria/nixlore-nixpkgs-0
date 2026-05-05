From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Tue, 05 May 2026 09:19:39 +0000
Message-ID: <510895.rc3187314186@nixpkgs.nixlore.dev>
In-Reply-To: <510895.rc3183579192@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.rc3183579192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3187314186
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/daed.nix b/nixos/modules/services/networking/daed.nix
> @@ -0,0 +1,191 @@
> [...]
> +          "~@swap"
> +        ];
> +        DevicePolicy = "closed";
> +      };
> +    };
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.configDir} 0755 root root - -"
> +    ];

Run `systemd-analyze security daed.service` repeatedly, provide the results to the AI, and discuss what measures are available. Then manually run NixOS tests and physical machine tests.

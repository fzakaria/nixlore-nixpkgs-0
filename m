From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Tue, 05 May 2026 11:20:02 +0000
Message-ID: <510895.rc3187995184@nixpkgs.nixlore.dev>
In-Reply-To: <510895.rc3183579192@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.rc3183579192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3187995184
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

I granted read access to the home directory because the settings include an example of using an external data file. The current exposure level is 3.0, and after testing it for a while, no issues have arisen, so the current configuration should be sufficient.

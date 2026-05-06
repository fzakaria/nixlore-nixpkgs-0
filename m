From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Wed, 06 May 2026 23:57:18 +0000
Message-ID: <510895.rc3198205874@nixpkgs.nixlore.dev>
In-Reply-To: <510895.patch.f6fd2c8bfaf5@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.patch.f6fd2c8bfaf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3198205874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/daed.nix b/nixos/modules/services/networking/daed.nix
> @@ -0,0 +1,198 @@
> [...]
> +      enable = mkEnableOption "opening `port` in the firewall";
> +      port = mkOption {
> +        type = types.port;
> +        default = 12345;
> +        description = ''
> +          Port to be opened. Consist with field `tproxy_port` in config file.
> +        '';
> +      };

Should we not use a generic settings option instead and reuse port from that?

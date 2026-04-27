From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Mon, 27 Apr 2026 07:59:45 +0000
Message-ID: <510895.rc3145715524@nixpkgs.nixlore.dev>
In-Reply-To: <510895.patch.f6fd2c8bfaf5@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.patch.f6fd2c8bfaf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3145715524
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/daed.nix b/nixos/modules/services/networking/daed.nix
> @@ -0,0 +1,139 @@
> [...]
> +        This option will override `assets`.
> +      '';
> +    };
> +
> +    openFirewall = {
> +      enable = mkEnableOption "opening `port` in the firewall" // {
> +        default = true;
> +      };

```suggestion
      enable = mkEnableOption "opening `port` in the firewall";
```

Opening ports in the firewall should be opt-in.

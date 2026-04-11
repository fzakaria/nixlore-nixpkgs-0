From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Sat, 11 Apr 2026 00:57:41 +0000
Message-ID: <502388.rc3067273451@nixpkgs.nixlore.dev>
In-Reply-To: <502388.patch.a580213d749c@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.patch.a580213d749c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3067273451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,342 @@
> [...]
> +        description = ''
> +          The device name of the serial port of the radio device.
> +          Ignored if {option}`services.openthread-border-router.radio.url` is set.
> +        '';
> +      };
> +
> +      baudRate = lib.mkOption {
> +        type = lib.types.int;

```suggestion
        type = lib.types.ints.positive;
```

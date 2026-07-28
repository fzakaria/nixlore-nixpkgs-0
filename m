From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uki: allow deviceTree to be excluded from UKI
Date: Tue, 28 Jul 2026 21:20:41 +0000
Message-ID: <546814.rc3669266118@nixpkgs.nixlore.dev>
In-Reply-To: <546814.patch.e949e860013c@nixpkgs.nixlore.dev>
References: <546814@nixpkgs.nixlore.dev> <546814.patch.e949e860013c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546814#discussion_r3669266118
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/uki.nix b/nixos/modules/system/boot/uki.nix
> @@ -60,6 +60,11 @@ in
>            By default this configuration file is created from {option}`boot.uki.settings`.
>          '';
>        };
> +
> +      includeDeviceTree = lib.mkEnableOption "Bundle the hardware.deviceTree into the UKI." // {

```suggestion
      includeDeviceTree = lib.mkEnableOption "Bundle the devicetree into the UKI." // {
```

small nit

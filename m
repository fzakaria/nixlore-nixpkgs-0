From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.8.0
Date: Fri, 11 Sep 2026 20:34:42 +0000
Message-ID: <562003.rc3993180413@nixpkgs.nixlore.dev>
In-Reply-To: <562003.patch.880ae08cd92f@nixpkgs.nixlore.dev>
References: <562003@nixpkgs.nixlore.dev> <562003.patch.880ae08cd92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562003#discussion_r3993180413
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -169,8 +169,9 @@ in
>      services.gnome.gnome-keyring.enable = lib.mkDefault true;
>      services.gvfs.enable = lib.mkDefault true;
>      services.orca.enable = lib.mkDefault (notExcluded pkgs.orca);
> -    services.power-profiles-daemon.enable = lib.mkDefault (
> -      !config.hardware.system76.power-daemon.enable
> +    services.system76-scheduler.enable = true;

```suggestion
    services.system76-scheduler.enable = lib.mkDefault true;
```

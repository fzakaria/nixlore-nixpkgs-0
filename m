From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sunshine: Add udev extra rules for uinput device
Date: Fri, 20 Mar 2026 02:06:57 +0000
Message-ID: <501024.rc2963608641@nixpkgs.nixlore.dev>
In-Reply-To: <501024.patch.768941d659c4@nixpkgs.nixlore.dev>
References: <501024@nixpkgs.nixlore.dev> <501024.patch.768941d659c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501024#discussion_r2963608641
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sunshine.nix b/nixos/modules/services/networking/sunshine.nix
> @@ -150,6 +150,9 @@ in
>      boot.kernelModules = [ "uinput" ];
>  
>      services.udev.packages = [ cfg.package ];
> +    services.udev.extraRules = ''

would [hardware.uinput.enable](https://search.nixos.org/options?channel=25.11&query=uinput&show=hardware.uinput.enable) work instead?

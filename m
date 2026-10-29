From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: fix dead links
Date: Thu, 29 Oct 2026 04:32:53 +0000
Message-ID: <580232.rc4408711546@nixpkgs.nixlore.dev>
In-Reply-To: <580232.rc4406680036@nixpkgs.nixlore.dev>
References: <580232@nixpkgs.nixlore.dev> <580232.rc4406680036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580232#discussion_r4408711546
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -374,7 +374,9 @@ in
>                  default = "basic";
>                  description = ''
>                    Dispatcher hook type. Look up the hooks described at
> -                  [https://developer.gnome.org/NetworkManager/stable/NetworkManager.html](https://developer.gnome.org/NetworkManager/stable/NetworkManager.html)
> +                  [
> +                    https://networkmanager.dev/docs/api/latest/

I can't see any reference to the hooks, there or on the current link. It almost looks like the proper link is here:

https://networkmanager.dev/docs/api/latest/NetworkManager-dispatcher.html

And the enum here is horribly out of date: https://github.com/TheRealGramdalf/nixpkgs/blame/8f8a0c42167f63c3cd0befd4b6d4029aba2c505c/nixos/modules/services/networking/networkmanager.nix#L82-L86

I've never used the option, so I don't know if that's correct.

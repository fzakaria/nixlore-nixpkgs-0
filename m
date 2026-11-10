From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: fix dead links
Date: Tue, 10 Nov 2026 22:45:39 +0000
Message-ID: <580232.rc4531513639@nixpkgs.nixlore.dev>
In-Reply-To: <580232.rc4406680036@nixpkgs.nixlore.dev>
References: <580232@nixpkgs.nixlore.dev> <580232.rc4406680036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580232#discussion_r4531513639
X-GitHub-Login: MrQubo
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

> Maybe adjust the description, adding something like
> 
> > if Network Manager requires scripts handling this action to be placed in a specific directory

It already says
> [...] choose the type depending on the output folder.

IMO that's good enough. And I think it's more or less the same as what you suggested?

Anyway, that documentation change should be for another PR, let's not extend scope of this PR.

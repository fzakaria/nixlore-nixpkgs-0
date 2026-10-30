From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: fix dead links
Date: Fri, 30 Oct 2026 21:37:18 +0000
Message-ID: <580232.rc4428700752@nixpkgs.nixlore.dev>
In-Reply-To: <580232.rc4406680036@nixpkgs.nixlore.dev>
References: <580232@nixpkgs.nixlore.dev> <580232.rc4406680036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580232#discussion_r4428700752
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

I don't feel know enough about the area to adjust the description properly. If you have a specific change I'm happy to include it, otherwise I'll just leave it at fixing the link.

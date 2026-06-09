From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karere: 2.5.5 -> 3.1.1
Date: Tue, 09 Jun 2026 12:20:49 +0000
Message-ID: <523828.rc3380513224@nixpkgs.nixlore.dev>
In-Reply-To: <523828.rc3375714112@nixpkgs.nixlore.dev>
References: <523828@nixpkgs.nixlore.dev> <523828.rc3375714112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523828#discussion_r3380513224
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
> @@ -2,57 +2,70 @@
> [...]
> -    appstream
>    ];
>  
>    buildInputs = [
> -    gtk4
>      libadwaita
>      webkitgtk_6_0
> -    glib-networking

Could it be that I have gnome installed? I am using sway but because of video conferencing I also have gnome. Maybe it sets environment variables that also apply to the sway session?

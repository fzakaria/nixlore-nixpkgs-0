From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blueman: Add option to enable Blueman tray applet
Date: Sat, 18 Apr 2026 22:28:57 +0000
Message-ID: <475107.rc3105933620@nixpkgs.nixlore.dev>
In-Reply-To: <475107.patch.edee972a6e4e@nixpkgs.nixlore.dev>
References: <475107@nixpkgs.nixlore.dev> <475107.patch.edee972a6e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475107#discussion_r3105933620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/blueman.nix b/nixos/modules/services/desktops/blueman.nix
> @@ -24,5 +30,15 @@ in
>      services.dbus.packages = [ pkgs.blueman ];
>  
>      systemd.packages = [ pkgs.blueman ];
> +
> +    systemd.user.services.blueman-applet = lib.mkIf cfg.withApplet {

Adding some hardening would be cool.

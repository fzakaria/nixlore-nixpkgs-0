From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Tue, 10 Mar 2026 19:59:24 +0000
Message-ID: <493708.rc2914125227@nixpkgs.nixlore.dev>
In-Reply-To: <493708.rc2879887206@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev> <493708.rc2879887206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#discussion_r2914125227
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -74,10 +78,21 @@ in
>      environment = {
>        systemPackages = [ cfg.package ];
>        etc."xdg/foot/foot.ini".source = settingsFormat.generate "foot.ini" cfg.settings;
> +
> +      etc."xdg/autostart/foot-server.desktop".source =

Yes. I was merely contemplating whether this is the cleanest way to add something to xdg autostart, not whether we should use xdg autostart or not.

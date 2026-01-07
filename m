From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: install xdg-user-dirs{,-gtk} systemd units
Date: Wed, 07 Jan 2026 17:38:15 +0000
Message-ID: <476727.rc2669445493@nixpkgs.nixlore.dev>
In-Reply-To: <476727.rc2660189785@nixpkgs.nixlore.dev>
References: <476727@nixpkgs.nixlore.dev> <476727.rc2660189785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476727#discussion_r2669445493
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
> @@ -388,7 +388,11 @@ in
>        systemd.packages = [

It might be slightly confusing that the module is enabling something that does not exist yet, though. So I would prefer targetting staging here as well.

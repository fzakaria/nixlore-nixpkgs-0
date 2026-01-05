From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: install xdg-user-dirs{,-gtk} systemd units
Date: Mon, 05 Jan 2026 03:24:01 +0000
Message-ID: <476727.rc2660189785@nixpkgs.nixlore.dev>
In-Reply-To: <476727.patch.a46c0676118a@nixpkgs.nixlore.dev>
References: <476727@nixpkgs.nixlore.dev> <476727.patch.a46c0676118a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476727#discussion_r2660189785
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
> @@ -388,7 +388,11 @@ in
>        systemd.packages = [

In the OP, you mention installing them in `systemPackages`.

Currently, this is a no-op until https://github.com/NixOS/nixpkgs/pull/476719 and #476704

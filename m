From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ente-auth: broken?
Date: Thu, 06 Nov 2025 08:48:26 +0000
Message-ID: <459076.c3495925562@nixpkgs.nixlore.dev>
In-Reply-To: <459076@nixpkgs.nixlore.dev>
References: <459076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459076#issuecomment-3495925562
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is nothing to change about ente-auth for this. The [qtile module](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/x11/window-managers/qtile.nix) should enable the Gnome keyring by default, just like the Niri module already does:

https://github.com/NixOS/nixpkgs/blob/b3d51a0365f6695e7dd5cdf3e180604530ed33b4/nixos/modules/programs/wayland/niri.nix#L27

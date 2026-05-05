From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add extraPackages
Date: Tue, 05 May 2026 01:39:59 +0000
Message-ID: <514937.c4375913801@nixpkgs.nixlore.dev>
In-Reply-To: <514937@nixpkgs.nixlore.dev>
References: <514937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514937#issuecomment-4375913801
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, yes. Out of the 5 programs you listed, I only use brightnessctl and xwayland-satellite. I don't want the other programs to be in my nix store and being updated when I never use them.

I also don't use most of these, but you are aware you can just overwrite the option? These only exist as the defaults. You aren't being forced to have these updated in your store, you're just encouraged to overwrite it in whatever way you'd like.

I also find it slightly helpful in terms of organization. Currently I have both sway and niri installed; it's nice that I can disable either the niri/sway module which also removes all the packages that I listed there specifically for that WM.

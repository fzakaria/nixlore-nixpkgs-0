From: "sjfalken" <sjfalken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshell: add missing libdrm headers
Date: Fri, 03 Apr 2026 03:56:15 +0000
Message-ID: <505711.c4181682193@nixpkgs.nixlore.dev>
In-Reply-To: <505711@nixpkgs.nixlore.dev>
References: <505711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505711#issuecomment-4181682193
X-GitHub-Login: sjfalken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It did fix the issue I was having. However, yesterday I updated to the newest versions of hyprshell and hyprland (on mobile right now so I don't have the version strings in front of me) and I ended up with a very similar issue during the plugin compilation process when hyprshell is launched, but for for a header from a different library than libdrm. At that point I assumed it had something to with how hyprshell was compiling the plugin. Or it could be something in my system.

I can attempt to replicate the problem in a fresh install in a nixos VM sometime tomorrow.

I was installing via the flake too, not from nixpkgs directly. Not sure if that is a factor.

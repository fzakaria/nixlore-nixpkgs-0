From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: allow configuration of bitness of loaded extest
Date: Thu, 29 Oct 2026 04:24:50 +0000
Message-ID: <520162.c6487896429@nixpkgs.nixlore.dev>
In-Reply-To: <520162@nixpkgs.nixlore.dev>
References: <520162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520162#issuecomment-6487896429
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I submit that I would love you to *not* drop it, as it also affects anyone running Gnome; Which is, like it or not, a sizable number of people, especially as Steam going 64 bit is about to come to a head. I am of the opinion that this is an incredibly low friction way to fix an issue that should be kept around at least until Valve themselves (or Gnome I guess?) correct the issue, which may *never* happen.

Right now on Wayland/Gnome, every time you turn on your controller you are presented with this dialog, which is fixed by extest:
https://github.com/user-attachments/assets/31b5b3f4-fdb9-49f4-aa96-37934b4f6a52

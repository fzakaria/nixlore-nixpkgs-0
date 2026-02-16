From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtklib-ex: add wrapGAppsHook3
Date: Mon, 16 Feb 2026 07:16:56 +0000
Message-ID: <484819.c3906831027@nixpkgs.nixlore.dev>
In-Reply-To: <484819@nixpkgs.nixlore.dev>
References: <484819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484819#issuecomment-3906831027
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

This is my first nixpkgs package I maintain so excuse me for being a slow/experienced reviewer. I tried to reproduce it quickly on stable nixos, but could not figure out how to reproduce it exactly on gnome desktop environment. Could you provide exact menus to click to reproduce?

Also looking at wrapGAppsHook3 in the nixpkgs manual it seems to be related to packaging Gnome/GTK apps. But this is a QT application so I am not quite sure how this hook manages to fix it for you.

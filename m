From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-wlr: Depends on one of [wmenu, wofi, rofi, bemenu]
Date: Tue, 16 Dec 2025 17:27:57 +0000
Message-ID: <471244.c3661633724@nixpkgs.nixlore.dev>
In-Reply-To: <471244@nixpkgs.nixlore.dev>
References: <471244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471244#issuecomment-3661633724
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can classify this as a bug. It's not practical for us to ship a default file chooser application within the derivation because people don't necessarily want to use that one, and it'd be more impractical to remove it than it would be to add one with the current package.

We could perhaps handle this by introducing a NixOS module that lets the user select a particular app, then automatically wrapping the portal derivation.

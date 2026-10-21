From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Wed, 21 Oct 2026 10:04:49 +0000
Message-ID: <574139.c6313332571@nixpkgs.nixlore.dev>
In-Reply-To: <574139@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#issuecomment-6313332571
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean replacing the libraries bundled in the AppImage (WebKitGTK, libsoup, GTK, …) with the ones from nixpkgs, keeping only Epic's own binary and `libEOSSDK`?

Exactly, when creating Nix packages always try to use libraries which are provided by nixpkgs themselves, not the bundled ones with the app. For libEOSSDK if it can be downloaded separately you should probably create a package for itself, so that then if needed it can be used by other packages.

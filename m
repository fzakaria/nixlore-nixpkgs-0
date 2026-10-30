From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: herdr-desktop at 0.1.9
Date: Fri, 30 Oct 2026 14:01:08 +0000
Message-ID: <580925.c6524652031@nixpkgs.nixlore.dev>
In-Reply-To: <580925@nixpkgs.nixlore.dev>
References: <580925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580925#issuecomment-6524652031
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building on aarch64-darwin (with `platforms` overridden). It fails while fetching `zigDeps`: `zig build --fetch=all` with nixpkgs' `zig_0_16` gets `TlsInitializationFailed` when connecting to codeberg.org, even outside the Nix sandbox (`curl` to the same URL works). I have no idea how to fix this, so I can't verify darwin. Linux-only is fine by me.

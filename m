From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update terraria-server version and sha256 for 1.4.5.3
Date: Mon, 02 Feb 2026 23:36:16 +0000
Message-ID: <486401.c3837829279@nixpkgs.nixlore.dev>
In-Reply-To: <486401@nixpkgs.nixlore.dev>
References: <486401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486401#issuecomment-3837829279
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work, because there were some changes to how sdl3 is bundled.
You can locally try to build the package with:
`NIXPKGS_ALLOW_UNFREE=1 nix-build -A terraria-server`
and you'll see that it's complaining.

Also, closing because this is a duplicate of https://github.com/NixOS/nixpkgs/pull/485637

From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: add boot.bcachefs.package
Date: Mon, 15 Sep 2025 04:51:36 +0000
Message-ID: <442667.c3290484489@nixpkgs.nixlore.dev>
In-Reply-To: <442667@nixpkgs.nixlore.dev>
References: <442667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442667#issuecomment-3290484489
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked on IRC and it looks like Kent [tagged a new release](https://github.com/koverstreet/bcachefs-tools/compare/v1.25.3...v1.31.0). 

Turns out people do [override bcachefs-tools](https://github.com/search?q=bcachefs-tools.overrideAttrs%20path%3A*.nix&type=code), having an option would be better instead of relying on overlays.

Note: update to 1.31.0 here https://github.com/NixOS/nixpkgs/pull/443062.

Backport PR here https://github.com/NixOS/nixpkgs/pull/443061

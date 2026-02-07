From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixbld wrong UID assignment according to login.defs
Date: Sat, 07 Feb 2026 01:30:27 +0000
Message-ID: <487759.c3863286286@nixpkgs.nixlore.dev>
In-Reply-To: <487759@nixpkgs.nixlore.dev>
References: <487759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487759#issuecomment-3863286286
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/etc/login.defs` seems to be defined [here](https://github.com/NixOS/nixpkgs/blob/dc1b4e57d4fdf67c81bdda43b1c35f1a088d2aaf/nixos/modules/programs/shadow.nix#L217), with the proper defaults in place. Do you have `security.shadow.enable = false`?

From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vampire: allow z3 override and add update script
Date: Thu, 05 Feb 2026 18:28:38 +0000
Message-ID: <487238.c3855430396@nixpkgs.nixlore.dev>
In-Reply-To: <487238@nixpkgs.nixlore.dev>
References: <487238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487238#issuecomment-3855430396
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We got rid of almost all other versions in nixpkgs a while ago so this is probably fine. When the next version drops we'll delete these patches.

Only other consumer I was aware of is fstar https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/fs/fstar/z3/default.nix#L16 which is an older version

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: remove unused/explicit nettle dependency
Date: Tue, 08 Dec 2026 13:40:14 +0000
Message-ID: <599239.c7518775988@nixpkgs.nixlore.dev>
In-Reply-To: <599239@nixpkgs.nixlore.dev>
References: <599239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599239#issuecomment-7518775988
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No objection overall.

I only know `knot-dns` in particular, and there's no usage of `nettle` in there, as it only uses `gnutls` (which uses `nettle`).  No idea why I put nettle into the nix expression in the original commit df07922e3e26ead710bbcabec53f290feb12dd04

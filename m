From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 30.0 -> 30.1
Date: Sun, 04 Jan 2026 05:18:44 +0000
Message-ID: <476387.c3707693865@nixpkgs.nixlore.dev>
In-Reply-To: <476387@nixpkgs.nixlore.dev>
References: <476387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476387#issuecomment-3707693865
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roconnor You are right! I was looking at signatures stored in guix.sigs, while our Nix script uses SHA256SUMS.asc files.

The only two people whose signatures are present in SHA256SUMS.asc file of all of 28.x, 29.x and 30.x releases are:
 - achow101
 - Emzy

The only signer added is now `willcl-ark`. Plus pre-existing 5 signers, **glozov** commented out.

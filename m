From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anthy: 9100h -> 1.0.0.20260213
Date: Wed, 02 Dec 2026 22:56:52 +0000
Message-ID: <549008.rc4777305390@nixpkgs.nixlore.dev>
In-Reply-To: <549008.patch.1765e9152a6b@nixpkgs.nixlore.dev>
References: <549008@nixpkgs.nixlore.dev> <549008.patch.1765e9152a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549008#discussion_r4777305390
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anthy-unicode/package.nix b/pkgs/by-name/an/anthy-unicode/package.nix

Checked what distros have migrated to the anthy fork, at least debian unstable has
https://repology.org/project/anthy/versions

While some have a separate anthy-unicode
https://repology.org/project/anthy-unicode/versions


(debian forky's `anthy` package uses this same fork but have [renamed everything from anthy-unicode to anthy](https://salsa.debian.org/debian/anthy/-/blob/34066c5f337d0d32937f3472b90793c2fa35d3a3/debian/patches/0001-rename.patch), we could do the same (using `substituteInPlace`) and slim down the release note but we probably should not do it as it'll be a maintenance burden

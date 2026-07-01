From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: add xtensa + esp
Date: Wed, 01 Jul 2026 13:09:05 +0000
Message-ID: <537158.c4855258124@nixpkgs.nixlore.dev>
In-Reply-To: <537158@nixpkgs.nixlore.dev>
References: <537158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537158#issuecomment-4855258124
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@theoparis https://git.sr.ht/~toastal/esp32-forked-poc this fails to build `gcc` as we don’t have the patches yet, but [applying patches from the 3 pull requests](https://git.sr.ht/~toastal/esp32-forked-poc/tree/pkgscross/item/nix/tamal/manifest.kdl#L5-8) at least evaluates. As such, you can’t quite `nix-build` or `nix-shell` at this point.

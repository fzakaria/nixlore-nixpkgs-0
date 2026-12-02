From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anthy: 9100h -> 1.0.0.20260213
Date: Wed, 02 Dec 2026 22:57:01 +0000
Message-ID: <549008.r6159949802@nixpkgs.nixlore.dev>
In-Reply-To: <549008@nixpkgs.nixlore.dev>
References: <549008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549008#pullrequestreview-6159949802
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The `anthy-zipcode` path in `ibus-anthy` has to be changed to `share/anthy-unicode/zipcode.t`
https://github.com/NixOS/nixpkgs/blob/e501604dc1e86fd7283d97d40fb6cfbf587241fd/pkgs/tools/inputmethods/ibus-engines/ibus-anthy/default.nix#L44

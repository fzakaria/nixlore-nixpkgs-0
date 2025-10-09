From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.customisation: add `getFinalPassthruWith` for unified missing `finalAttrs.passthru.<attr>` handling
Date: Thu, 09 Oct 2025 12:33:07 +0000
Message-ID: <446760.c3385658204@nixpkgs.nixlore.dev>
In-Reply-To: <446760@nixpkgs.nixlore.dev>
References: <446760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446760#issuecomment-3385658204
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we move it under `stdenv`?

The alternative, in my mind, is to put it next to `make-derivation.nix`, maybe in `pkgs/stdenv/generic/passthru.nix` and have that specific file be imported by `pkgs/test/stdenv/default.nix` and tested that way. Much of what's in `make-derivation.nix` could be extracted and unit tested in this way, I note.

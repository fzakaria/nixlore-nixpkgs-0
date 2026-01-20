From: "chordtoll" <chordtoll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.stdcompat: 19 -> 21.1
Date: Tue, 20 Jan 2026 07:40:09 +0000
Message-ID: <480830.rc2707137248@nixpkgs.nixlore.dev>
In-Reply-To: <480830.rc2704685196@nixpkgs.nixlore.dev>
References: <480830@nixpkgs.nixlore.dev> <480830.rc2704685196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480830#discussion_r2707137248
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/stdcompat/default.nix b/pkgs/development/ocaml-modules/stdcompat/default.nix

Looks like that's correct - stdcompat attempts compatibility super far back, but only guarantees it starting at 4.11
https://github.com/ocamllibs/stdcompat/blob/71a2e6a19e20bb6b29757a491ffb1db3995b3145/stdcompat.opam#L11

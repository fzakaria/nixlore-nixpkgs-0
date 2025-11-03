From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocb: init at 0.2
Date: Mon, 03 Nov 2025 22:26:44 +0000
Message-ID: <458144.rc2488039295@nixpkgs.nixlore.dev>
In-Reply-To: <458144.rc2487815474@nixpkgs.nixlore.dev>
References: <458144@nixpkgs.nixlore.dev> <458144.rc2487815474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458144#discussion_r2488039295
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocb/default.nix b/pkgs/development/ocaml-modules/ocb/default.nix

They are actually used (in `src/bin/dune`) but indeed, they are missing from the upstream opam file (at least `fmt` is) (it works because IIRC prelude propagates them) but that should be fixed upstream (I am upstream in this case, I'll fix it).

From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alt-ergo-free: 2.4.3 and ocamlPackages.ocplib-simplex: 0.4.1
Date: Tue, 10 Feb 2026 10:13:13 +0000
Message-ID: <488760.c3876663508@nixpkgs.nixlore.dev>
In-Reply-To: <488760@nixpkgs.nixlore.dev>
References: <488760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488760#issuecomment-3876663508
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alt-ergo is not published under a free license, see [this line](https://github.com/NixOS/nixpkgs/blob/d6c71932130818840fc8fe9509cf50be8c64634f/pkgs/by-name/al/alt-ergo/package.nix#L80).

`alt-ergo-free` is the version published with a free license and is basically an older version of `alt-ergo`.

Having `alt-ergo-free` allows to avoid going through `NIXPKGS_ALLOW_UNFREE` and I believe it is worth having it. For instance, I'd like to offer alt-ergo support in `smtml` and `owi` in NixOS, but this is too annoying with the commercial version for this reason, having `alt-ergo-free` would fix this issue. Note that it is also packaged [in opam](https://opam.ocaml.org/packages/alt-ergo-free/). 

FYI @Halbaroth and I are working at OCamlPro, the company maintaining Alt-Ergo, so we are aware that bugs were fixed in the latest commercial version.

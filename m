From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocb: init at 0.2
Date: Mon, 03 Nov 2025 21:00:06 +0000
Message-ID: <458144.rc2487840391@nixpkgs.nixlore.dev>
In-Reply-To: <458144.rc2487814280@nixpkgs.nixlore.dev>
References: <458144@nixpkgs.nixlore.dev> <458144.rc2487814280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458144#discussion_r2487840391
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocb/default.nix b/pkgs/development/ocaml-modules/ocb/default.nix

also for `minimalOCamlVersion`, if [upstream declared minimum version](https://github.com/OCamlPro/ocb/blob/27cb9754015c043ce9631012ebf44c4a4b73ecbb/ocb.opam#L13), we should faithfully matched them or try a couple versions and set it to the lowest possible version that would build (or dont set it at all)

From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.goblint-cil: init at 2.0.6
Date: Thu, 04 Dec 2025 19:21:44 +0000
Message-ID: <467888.c3613976885@nixpkgs.nixlore.dev>
In-Reply-To: <467888@nixpkgs.nixlore.dev>
References: <467888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467888#issuecomment-3613976885
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am trying to get [Seacoral](https://github.com/OCamlPro/seacoral) to run on nix, and it requires [`(goblint-cil (and ( >= 2 )( < 2.0.7 )))`](https://github.com/OCamlPro/seacoral/blob/f50a33579994fb25107720abd5aa4e7a3dc68b03/dune-project#L497) so I started with this version.

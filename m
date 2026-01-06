From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_qcheck: 0.7 -> 0.9
Date: Tue, 06 Jan 2026 17:07:16 +0000
Message-ID: <477473.c3715538338@nixpkgs.nixlore.dev>
In-Reply-To: <477473@nixpkgs.nixlore.dev>
References: <477473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477473#issuecomment-3715538338
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use them in a few of my libraries/programs, but I'm not sure it makes sense to add most of those to nixpkgs. Like either it's really meant for me or it is more experimental and not polished enough, like[ppx_deriving_biniou](https://github.com/LesBoloss-es/Camelotte/tree/main/ppx_deriving_biniou). I could maybe clean up the latter, but it's a lot of work just to have a test case :p

An alternative that requires a bit of work but would be nicer would be to contribute to ppx_deriving_qcheck and add tests that we would then pick up in the Nix package. This would benefit the most people, I believe, including users of OPAM and the maintainers of ppx_deriving_qcheck themselves.

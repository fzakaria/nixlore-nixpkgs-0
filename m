From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng: drop ocaml <=4.08
Date: Mon, 13 Oct 2025 20:48:32 +0000
Message-ID: <427222.r3333003790@nixpkgs.nixlore.dev>
In-Reply-To: <427222@nixpkgs.nixlore.dev>
References: <427222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427222#pullrequestreview-3333003790
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going by https://ocaml.org/tools/compiler-release-cycle, it seems like they generally only support the latest compiler version for bug fixes, and there’s plausibly no 4.x version in support:

> Once OCaml 5 is stabilised, this extended support of OCaml 4.14 will stop. Currently, we expect to support OCaml 4.14 until OCaml 5.4 (around April 2025).

OCaml 5.4.0 came out a few days ago. I’m not an OCaml user, so I can’t really judge whether 4.09, 4.10, 4.11, 4.12, 4.13, 4.14, 5.0, 5.1, 5.2, and 5.3 are enough unsupported compilers to meet people’s needs, but… I’d hope so at least :)

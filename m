From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: fix cross-compile by adding bootstrapping ocaml
Date: Tue, 21 Jul 2026 01:04:11 +0000
Message-ID: <542468.c5029017763@nixpkgs.nixlore.dev>
In-Reply-To: <542468@nixpkgs.nixlore.dev>
References: <542468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542468#issuecomment-5029017763
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems `ocamlc` is needed for some bootstrapping bit of the cross-compilation for OCaml, but it isn’t provided (yet).

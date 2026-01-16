From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sandhole: move cmake to nativeBuildInputs
Date: Fri, 16 Jan 2026 17:54:09 +0000
Message-ID: <480666.c3761162251@nixpkgs.nixlore.dev>
In-Reply-To: <480666@nixpkgs.nixlore.dev>
References: <480666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480666#issuecomment-3761162251
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[According to the documentation](https://github.com/NixOS/nixpkgs/blob/7c8cdf6de9d93b72fe3f81b8a09e33ffbac67ee9/doc/stdenv/stdenv.chapter.md?plain=1#L496), `strictDeps` is true by default for the Rust builder:

> The specialized `build*` functions for dlang, emacs, go, nim, ocaml, python, and rust enable this option by default.

Still, it doesn't hurt to make it explicit, so I've gone ahead and done just so.

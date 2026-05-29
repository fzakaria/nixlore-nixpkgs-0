From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: parallelize build_bin via Makefile jobserver
Date: Fri, 29 May 2026 16:45:29 +0000
Message-ID: <503809.c4577652762@nixpkgs.nixlore.dev>
In-Reply-To: <503809@nixpkgs.nixlore.dev>
References: <503809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503809#issuecomment-4577652762
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a spin on another codebase using crate2nix, it didn't seem to have regressed anything at least, and I assume you also tested this heavily on your projects.

Still not really a fan of the increased complexity, but as long as we still concatenate bash scripts there's probably no nicer way to do this.

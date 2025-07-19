From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tests.fetchgit.dumb-http-signed-tag
Date: Sat, 19 Jul 2025 22:31:02 +0000
Message-ID: <426056.c3092606876@nixpkgs.nixlore.dev>
In-Reply-To: <426056@nixpkgs.nixlore.dev>
References: <426056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426056#issuecomment-3092606876
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent! Thank you for knowing how that bit of process works :)

I'm going to see if this is a test we could duplicated usefully and safely with an existing NixOS repository -- a bunch of the other tests use NixOS/nix and it'd make sense to do the same here -- but I've not quite got my head around what this test is trying to test that's distinct from the others.

It'd probably make sense to move the pineapplehunter/nix-test-repo-with-submodule test repository on the same basis.

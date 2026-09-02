From: "kakooch" <kakooch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cli: init at 0.211.0
Date: Wed, 02 Sep 2026 12:51:49 +0000
Message-ID: <537432.c5509817727@nixpkgs.nixlore.dev>
In-Reply-To: <537432@nixpkgs.nixlore.dev>
References: <537432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537432#issuecomment-5509817727
X-GitHub-Login: kakooch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 0.211.0.

The 0.210.1 tag this PR originally pinned was withdrawn upstream, so its release assets now return 404 and
the derivation could not have built for a reviewer. Apologies for the noise.

Both hashes were recomputed rather than carried over:

- `hash` from `nix-prefetch-url --unpack` on the v0.211.0 tarball
- `vendorHash` from a real build against `lib.fakeHash`, taking the `got:` value

`v0.211.0` assets return 200; the withdrawn `v0.210.1` returns 404, so the change is not cosmetic.

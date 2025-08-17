From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: enable separateDebugInfo (on non-static builds)
Date: Sun, 17 Aug 2025 19:23:13 +0000
Message-ID: <433603.c3194600575@nixpkgs.nixlore.dev>
In-Reply-To: <433603@nixpkgs.nixlore.dev>
References: <433603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433603#issuecomment-3194600575
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i would expect the hash for darwin builds to not change by this PR -- because of how [stdenv gates `separateDebugInfo`](https://github.com/NixOS/nixpkgs/blob/7198fdca2dfb2a9944cf126205c0c1f45089fc02/pkgs/stdenv/generic/make-derivation.nix#L327) to only Linux systems.

however, i don't have a mac to build/eval `nix` on and `pkgsCross.x86_64-darwin.nix` does not eval ("Package ‘x86_64-apple-darwin-cctools-1010.6’ is not available on the requested hostPlatform").

@wolfgangwalther  how am i supposed to investigate darwin builds?

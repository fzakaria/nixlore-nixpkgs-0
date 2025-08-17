From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add all meta-test
Date: Sun, 17 Aug 2025 12:05:18 +0000
Message-ID: <431498.c3194341582@nixpkgs.nixlore.dev>
In-Reply-To: <431498@nixpkgs.nixlore.dev>
References: <431498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431498#issuecomment-3194341582
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TIL that `nix build` doesn't just build all derivations within an attribute set. I always just do `nix-build -A k3s.tests` to run all tests but there doesn't seem to be an easy alternative for `nix build`.

I would prefer to not add a test for this but use an equivalent of `nix-build -A k3s.tests`, if it exists.

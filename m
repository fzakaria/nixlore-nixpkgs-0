From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 4.23.1 -> 4.23.2
Date: Wed, 26 Aug 2026 13:54:05 +0000
Message-ID: <556092.c5426353208@nixpkgs.nixlore.dev>
In-Reply-To: <556092@nixpkgs.nixlore.dev>
References: <556092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556092#issuecomment-5426353208
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell does `nix-build . -A python3Packages.cyclopts --argstr system aarch64-darwin` pass.

Hydra doesn't complain either: https://hydra.nixos.org/build/343614650

On 2026-08-24 there were [test failures](https://hydra.nixos.org/build/343097955/step/1/log) in the parts of `tests/completion/test_behavior.py`. It could be that those tests are sensitive. Hard to tell as I don't have access do a darwin system (beside the community builder). We could exclude those test conditionally if the failures return.

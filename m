From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Wed, 11 Mar 2026 17:27:03 +0000
Message-ID: <472287.r3931270240@nixpkgs.nixlore.dev>
In-Reply-To: <472287@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#pullrequestreview-3931270240
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff looks good.

Could we add some test cases for the `cargoHash` overriding via `overrideAttrs` or referenced from `finalAttrs` in `test/overriding.nix`?

@NixOS/rust, should overriding/evaluation tests for `buildRustPackage` be added to the global `test/overriding.nix`, or should we add files under directory `pkgs/build-support/rust/test`?

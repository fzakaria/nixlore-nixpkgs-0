From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn (darwin): 6.4.0 -> 6.5.0
Date: Sun, 07 Jun 2026 21:09:24 +0000
Message-ID: <528944.c4644107917@nixpkgs.nixlore.dev>
In-Reply-To: <528944@nixpkgs.nixlore.dev>
References: <528944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528944#issuecomment-4644107917
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will surely notify people of this requirement in the future.

Adding `strictDeps = true` depends on the derivation builder. Some builders already add it by default. For instance, `buildRustPackage` already adds it by default, so there’s no need to add it in a derivation built with `buildRustPackage`.

https://github.com/NixOS/nixpkgs/blob/8d6004ab5821cb38ad2aac4eb4e7fe87ded45ffe/pkgs/build-support/rust/build-rust-package/default.nix#L176

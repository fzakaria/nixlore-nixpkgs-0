From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systems: add wasip2
Date: Wed, 01 Jul 2026 14:07:10 +0000
Message-ID: <537433.c4855955681@nixpkgs.nixlore.dev>
In-Reply-To: <537433@nixpkgs.nixlore.dev>
References: <537433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537433#issuecomment-4855955681
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually had need for this just this morning for building Gram/Zed extensions (which use wasip2) so the timing is amazing. :)

> Rust still needs some further effort to work out of the box

Is this referring to your `buildRustCrate` PR that is already up or does `rustPlatform.buildRustPackage` also currently not work? `buildRustCrate` is only needed for `crate2nix` projects, which do not exist inside nixpkgs (anymore). If `rustPlatform.buildRustPackage` needs further investigation I'd be happy to help.

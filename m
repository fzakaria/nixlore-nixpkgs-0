From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-plus: 0.27.7 -> 0.28.1
Date: Tue, 21 Apr 2026 03:51:27 +0000
Message-ID: <509295.c4285803258@nixpkgs.nixlore.dev>
In-Reply-To: <509295@nixpkgs.nixlore.dev>
References: <509295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509295#issuecomment-4285803258
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea how to build a native wasm package with `buildRustPackage`... do I just use `pkgsCross.wasm32-unknown-none.rustPlatform.buildRustPackage`? that feels a bit off

maybe just `cargoBuildFlags = [ "--target=wasm32-unknown-unknown" ];`? but then it still builds for the host platform

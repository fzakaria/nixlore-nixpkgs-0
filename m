From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systems: add wasip2
Date: Wed, 08 Jul 2026 09:49:29 +0000
Message-ID: <537433.c4913535267@nixpkgs.nixlore.dev>
In-Reply-To: <537433@nixpkgs.nixlore.dev>
References: <537433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537433#issuecomment-4913535267
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting `rustPlatform.buildRustPackage` to work on top of this was easy enough, thank you for the great work!
https://github.com/niklaskorz/nixpkgs/commit/6da901a408ae91ee140bc8e94081d758f0a73126

However, I haven't quite found out yet how to make `wasm-component-ld` the default linker for the wasm32-wasip2 target, so I had to explicitly pass the linker arg:
https://github.com/niklaskorz/nixpkgs/blob/daa2f913bb4ff82fd6b58a189a4c497a565a5a84/pkgs/by-name/gr/gram/gdscript.nix#L42-L46

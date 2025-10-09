From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: fix multiple-output derivation
Date: Thu, 09 Oct 2025 18:35:25 +0000
Message-ID: <450383.r3320211600@nixpkgs.nixlore.dev>
In-Reply-To: <450383@nixpkgs.nixlore.dev>
References: <450383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450383#pullrequestreview-3320211600
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks a lot for the quick fix @nekowinston and for taking the time to address this issue. I had pending to check the right fix for it, so thank you for that!

Thanks for the heads up on rustc/cargo 1.91. I checked:

- `nix-build -A wasmtime.dev`
- `nix-build -A wasmtime.lib`
- `nix-build -A wasmtime.out`
- `nix-build -A wasmtime`
- `nix-shell --pure -I nixpkgs=$PWD -p wasmtime --run "wasmtime --version"`
- `nix run .#wasmtime -- --version`

Reviewed-by: ereslibre <ereslibre@users.noreply.github.com>

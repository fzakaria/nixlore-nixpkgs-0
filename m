From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.23.4 -> 0.24.0
Date: Tue, 22 Jul 2025 07:36:30 +0000
Message-ID: <426899.c3101450493@nixpkgs.nixlore.dev>
In-Reply-To: <426899@nixpkgs.nixlore.dev>
References: <426899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426899#issuecomment-3101450493
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, `python3Packages.rerun-sdk` is failing:
```
Generating JS bindings for wasm…
Error: Failed to run wasm-bindgen: cannot import from modules (`env`) with `--no-modules`. This is often because some dependency is calling `std::time::Instant::now()` or similar. You can try diagnosing this with:
wasm2wat /build/source/target_wasm/wasm32-unknown-unknown/web-release/re_viewer.wasm | rg '"env"'
wasm2wat /build/source/target_wasm/wasm32-unknown-unknown/web-release/re_viewer.wasm | rg 'call .now\b' -B 20

You can also try https://rustwasm.github.io/twiggy/usage/command-line-interface/paths.html#twiggy-paths
```

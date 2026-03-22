From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 125 -> 126
Date: Sun, 22 Mar 2026 01:23:58 +0000
Message-ID: <494399.c4105075357@nixpkgs.nixlore.dev>
In-Reply-To: <494399@nixpkgs.nixlore.dev>
References: <494399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494399#issuecomment-4105075357
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like there's a newer version available: https://github.com/WebAssembly/binaryen/releases/tag/version_128
> 
> I removed the patches and was able to build on x86_64-linux, tested against the hello-world project at https://wasm-bindgen.github.io/wasm-bindgen/ and wasm-pack.
> 
> ```
> [INFO]: found wasm-opt at "/nix/store/k868mkl8y6scmx50k9kjhbr4rgcdsf9k-binaryen-128/bin/wasm-opt"
> [INFO]: Optimizing wasm binaries with `wasm-opt`...
> [INFO]: Optional fields missing from Cargo.toml: 'repository', 'license'. These are not necessary, but recommended
> [INFO]: ✨   Done in 3.08s
> [INFO]: 📦   Your wasm pkg is ready to publish at src/hello-wasm/pkg.
> ```

Also tested and it works on aarch64-darwin with the sandbox enabled.

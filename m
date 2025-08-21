From: "mccurdyc" <mccurdyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envoy: switch default WASM runtime to wasmtime
Date: Thu, 21 Aug 2025 21:45:28 +0000
Message-ID: <435633.c3212170929@nixpkgs.nixlore.dev>
In-Reply-To: <435633@nixpkgs.nixlore.dev>
References: <435633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435633#issuecomment-3212170929
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth I don't disagree about which is "better" ❤️ . I don't have experience with either, but I am more aware of V8 and wasmtime and therefore, those were what I initially reached for and was confused by the original default of WAMR.

When discussing which should be the default, we should probably prefer the priority list that Envoy follows:

https://www.envoyproxy.io/docs/envoy/latest/api-v3/extensions/wasm/v3/wasm.proto#envoy-v3-api-field-extensions-wasm-v3-vmconfig-runtime

> The priority to search for the available engine is: v8 -> wasmtime -> wamr.

https://github.com/user-attachments/assets/a5bca16d-17da-4343-8a83-9dae7b6cd1d6

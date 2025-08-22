From: "mccurdyc" <mccurdyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envoy: switch default WASM runtime to wasmtime
Date: Fri, 22 Aug 2025 02:14:20 +0000
Message-ID: <435633.c3212800338@nixpkgs.nixlore.dev>
In-Reply-To: <435633@nixpkgs.nixlore.dev>
References: <435633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435633#issuecomment-3212800338
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
# checked out your branch https://github.com/lukegb/nixpkgs/tree/envoy
[mccurdyc@nuc] [by-name/en/envoy] [HEAD(f89b85d)]                                                                
22:12:09 %% nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {wasmRuntime="wasmtime";}' 
```
🤞 letting this run tonight.

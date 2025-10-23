From: "mccurdyc" <mccurdyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envoy: switch default WASM runtime to wasmtime
Date: Thu, 23 Oct 2025 16:19:46 +0000
Message-ID: <435633.c3437923625@nixpkgs.nixlore.dev>
In-Reply-To: <435633@nixpkgs.nixlore.dev>
References: <435633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435633#issuecomment-3437923625
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just dropping a note for folks who come across this in the future.

I've talked with reputible folks in the WASM community regarding the preference of Wasmtime vs WAMR (specifically, not about v8, etc) and  it was mentioned that the preference is for Wasmtime because "[Wasmtime] has a bunch of security and correctness and standards-compliance benefits over WAMR, which is described in this blog post: https://bytecodealliance.org/articles/security-and-correctness-in-wasmtime"

- https://bytecodealliance.org/articles/security-and-correctness-in-wasmtime

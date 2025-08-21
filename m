From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envoy: switch default WASM runtime to wasmtime
Date: Thu, 21 Aug 2025 21:46:07 +0000
Message-ID: <435633.c3212172248@nixpkgs.nixlore.dev>
In-Reply-To: <435633@nixpkgs.nixlore.dev>
References: <435633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435633#issuecomment-3212172248
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mainly believe that WARM is probably a fine choice for Envoy since it is an edge computing thingy, and WAMR is targeted at applications where memory is at a premium, not just embedded applications. For edge computing you generally want as many guests as possible on a host. Wasmtime is definitely great for general-purpose usage of WASM. 

I don't necessarily think switching to wasmtime is a bad idea, just that for the users of Envoy, does it make sense?

From: "mccurdyc" <mccurdyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envoy: switch default WASM runtime to wasmtime
Date: Thu, 21 Aug 2025 21:55:26 +0000
Message-ID: <435633.c3212191177@nixpkgs.nixlore.dev>
In-Reply-To: <435633@nixpkgs.nixlore.dev>
References: <435633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435633#issuecomment-3212191177
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. I think wasmtime should be preferred over WAMR if these are the only two that can be built.

But if we get V8 working, then that should become the default.

And to your excellent point about if making it configurable doesn't work, it shouldn't be configurable. I definitely agree that it should NOT be configurable if it doesn't "just work" with all of them.

And from my discussions with @lukegb it sounds like each will require different overrides to make them work, so maybe that's a goal that we work toward?

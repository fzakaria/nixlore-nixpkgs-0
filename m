From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envoy: switch default WASM runtime to wasmtime
Date: Thu, 21 Aug 2025 21:48:46 +0000
Message-ID: <435633.c3212177394@nixpkgs.nixlore.dev>
In-Reply-To: <435633@nixpkgs.nixlore.dev>
References: <435633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435633#issuecomment-3212177394
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I generally lean for whatever upstream recommends so then I think this change is probably good then.

This is a configurable option, but if a user changes it (say back to WAMR), does resulting build actually work? It may be worth either:
1. Removing the config option if support for actually changing the config option is not upheld
2. Adding a passthru test for each option that is support

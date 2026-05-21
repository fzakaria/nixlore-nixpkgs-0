From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmtime: 44.0.1 -> 45.0.0
Date: Thu, 21 May 2026 20:22:38 +0000
Message-ID: <522774.c4512459826@nixpkgs.nixlore.dev>
In-Reply-To: <522774@nixpkgs.nixlore.dev>
References: <522774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522774#issuecomment-4512459826
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 20 `python3Packages.wasmtime` cascades are upstream-blocked: `bytecodealliance/wasmtime-py` is still on 44.0.0 (the v45 ABI dropped `wasmtime_exn_delete`). A `wasmtime-py` v45 release typically follows the C library within a couple of days; once it's on PyPI a follow-up bump to `python3Packages.wasmtime` will green this up. Happy to hold this PR until then, or land it with `python3Packages.wasmtime` temporarily marked broken — whichever you prefer.

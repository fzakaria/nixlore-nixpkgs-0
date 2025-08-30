From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmtime: don't propagate binaries for C API & library
Date: Sat, 30 Aug 2025 16:36:07 +0000
Message-ID: <438391.c3239390473@nixpkgs.nixlore.dev>
In-Reply-To: <438391@nixpkgs.nixlore.dev>
References: <438391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438391#issuecomment-3239390473
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nekowinston thanks for the context. I think it would make sense to change that as another PR, and I'd be fine approving that. I didn't have the real need to optimize that much, but I think it makes sense if it helps for the `neovim` case you mentioned.

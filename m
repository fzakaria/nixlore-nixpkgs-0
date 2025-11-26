From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: only set RUSTFLAGS if non-empty
Date: Wed, 26 Nov 2025 01:16:18 +0000
Message-ID: <464992.c3578326970@nixpkgs.nixlore.dev>
In-Reply-To: <464992@nixpkgs.nixlore.dev>
References: <464992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464992#issuecomment-3578326970
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we start using our own flags `RUSTFLAGS_TARGET` and `RUSTFLAGS_HOST` which then are merged? That would help mitigate overwriting RUSTFLAGS already defined for cross compilation.

I don't see these variables exist?

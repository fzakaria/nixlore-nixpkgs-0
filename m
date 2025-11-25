From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: only set RUSTFLAGS if non-empty
Date: Tue, 25 Nov 2025 18:19:55 +0000
Message-ID: <464992.c3576965590@nixpkgs.nixlore.dev>
In-Reply-To: <464992@nixpkgs.nixlore.dev>
References: <464992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464992#issuecomment-3576965590
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we start using our own flags `RUSTFLAGS_TARGET` and `RUSTFLAGS_HOST` which then are merged? That would help mitigate overwriting RUSTFLAGS already defined for cross compilation.

Good idea, try if it works for cosmic?

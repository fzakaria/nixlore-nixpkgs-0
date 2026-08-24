From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.13 -> 1.4.0
Date: Mon, 24 Aug 2026 09:33:10 +0000
Message-ID: <519796.c5393321957@nixpkgs.nixlore.dev>
In-Reply-To: <519796@nixpkgs.nixlore.dev>
References: <519796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519796#issuecomment-5393321957
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `anytype` and `cyberstrike` both look like `Bun 1.4` behavior changes, `kilo` looks like the package itself was already broken.

As far as I see, `cyberstrike` **has never been built** on `aarch64-darwin` or `aarch64-linux` throughout its lifetime (1 init, 2 updates). Its maintainers have only tried on `x86_64-linux`, pass, then merge. Cyberstrike packaging itself is broken, it assumes the environment is always `x86_64-linux`. So it is unrelated with Bun 1.14 update.

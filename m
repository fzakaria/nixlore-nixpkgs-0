From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylance: 0.39.0 -> 1.0.0
Date: Sun, 14 Dec 2025 02:06:58 +0000
Message-ID: <470252.c3650058933@nixpkgs.nixlore.dev>
In-Reply-To: <470252@nixpkgs.nixlore.dev>
References: <470252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470252#issuecomment-3650058933
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this is where the cargo. Toml can be found

https://github.com/pola-rs/polars/tree/main/py-polars%2Fruntime%2Fpolars-runtime-64

So the source has to be changed to py-polars/runtime/runtime-64

They also have a make command but we can leave integrating that for later to not overload you on this pr

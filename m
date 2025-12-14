From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylance: 0.39.0 -> 1.0.0
Date: Sun, 14 Dec 2025 02:04:30 +0000
Message-ID: <470252.c3650057445@nixpkgs.nixlore.dev>
In-Reply-To: <470252@nixpkgs.nixlore.dev>
References: <470252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470252#issuecomment-3650057445
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Polars changed the path
They changed this to nest under runtime
So this has to be updated to be py-polars/runtime

https://github.com/pola-rs/polars/commit/d3aa828eebe029e73a33b6e247cae95f03206666

Let me check the exact path (verify that there hasn't been changes since then).

I would force push myself, but I recently had a daughter so I'm stuck on my phone for a while)

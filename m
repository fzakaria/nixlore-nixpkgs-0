From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uv-build: make patch unconditional
Date: Mon, 02 Nov 2026 23:02:59 +0000
Message-ID: <581119.c6590700128@nixpkgs.nixlore.dev>
In-Reply-To: <581119@nixpkgs.nixlore.dev>
References: <581119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581119#issuecomment-6590700128
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would change the non-loongarch64 builds as well, so I don't think this is a good idea.

Why not? It's fine to rebuild everything on staging.
This guarantees that the patch also applies after future updates to uv-build.

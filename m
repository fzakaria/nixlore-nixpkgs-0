From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fflas-ffpack: detect OpenMP
Date: Sun, 29 Mar 2026 19:13:55 +0000
Message-ID: <504738.c4150893664@nixpkgs.nixlore.dev>
In-Reply-To: <504738@nixpkgs.nixlore.dev>
References: <504738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504738#issuecomment-4150893664
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the build failures for `linbox` on `aarch64-linux` and `aarch64-darwin` are not because of this change: https://hydra.nixos.org/build/324522252/log/tail.

I added [a commit](https://github.com/NixOS/nixpkgs/pull/504738/commits/93d5e2a3175d9dafa60d54d5bb31d91ac2d032e4) which hopefully fixes the `fflas-ffpack` build on `x86_64-darwin`.

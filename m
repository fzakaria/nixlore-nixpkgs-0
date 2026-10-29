From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-26.05] element-{desktop,web-unwrapped}: 1.12.30 -> 1.12.33, use electron 44, element-call: 0.20.3 -> 0.28.0
Date: Thu, 29 Oct 2026 23:03:00 +0000
Message-ID: <580679.c6510561208@nixpkgs.nixlore.dev>
In-Reply-To: <580679@nixpkgs.nixlore.dev>
References: <580679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580679#issuecomment-6510561208
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picking all `element-call` changes to update to 0.28.0 gets us to:
```
error: hash mismatch in fixed-output derivation '/nix/store/r5r78gk235r505zrwz780wj6kxm2an1p-element-call-component-pnpm-deps.drv':
           likely URL: (unknown)
            specified: sha256-azoAg2QMTyDVPK7tN5M8o9rycAnpQNcozDjInX6gQv8=
                  got: sha256-ssV8TvbyYXTERoko35drbVdhH73SYKKskNd+BXILiOE=
        expected path: /nix/store/9ygb7scjr5mzhaxb763qp8d3z8msfs87-element-call-component-pnpm-deps
             got path: /nix/store/5v772frb7ravk3wxsdc4r2z2h9hb722x-element-call-component-pnpm-deps
```

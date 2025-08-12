From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pocket-id: 1.6.4 -> 1.7.0
Date: Tue, 12 Aug 2025 12:38:52 +0000
Message-ID: <432938.c3179161396@nixpkgs.nixlore.dev>
In-Reply-To: <432938@nixpkgs.nixlore.dev>
References: <432938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432938#issuecomment-3179161396
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried to build this on aarch64-linux:

```console
       > Finished pnpmConfigHook
       > configurePhase completed in 44 seconds
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       >
       > > pocket-id-frontend@1.7.0 build /build/source/frontend
       > > vite build
       >
       > /nix/store/7kikw5rk313fsd7qx4kh019d14wd491g-stdenv-linux/setup: line 1770:  1216 Illegal instruction        (core dumped) pnpm --filter pocket-id-frontend build
```

https://github.com/NixOS/nixpkgs/pull/398518 and links from that could help, but I'm not sure if it's related. I don't have time right now to debug, maybe tomorrow

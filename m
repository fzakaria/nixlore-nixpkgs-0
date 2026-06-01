From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlist: remove fuse; 4.2.1 -> 4.2.2
Date: Mon, 01 Jun 2026 02:47:37 +0000
Message-ID: <526264.c4589167702@nixpkgs.nixlore.dev>
In-Reply-To: <526264@nixpkgs.nixlore.dev>
References: <526264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526264#issuecomment-4589167702
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
openlist-frontend-pnpm-deps> /nix/store/0y3vzjqz42dmyasywgr6ipcfb0nwdzvy-stdenv-darwin/setup: line 1831: 36774 Killed: 9                  pnpm install --force --ignore-scripts --registry="$NIX_NPM_REGISTRY" --frozen-lockfile
```

pnpm in GHA Darwin runners probably gave up, need someone with actual macOS machine to run `nixpkgs-review`?

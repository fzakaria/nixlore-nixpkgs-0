From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openclaw: 2026.5.7 -> 2026.5.12
Date: Wed, 20 May 2026 18:24:02 +0000
Message-ID: <521248.c4501381776@nixpkgs.nixlore.dev>
In-Reply-To: <521248@nixpkgs.nixlore.dev>
References: <521248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521248#issuecomment-4501381776
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 I just reran on my mac locally and I actually got the same error as the x86 darwin build did about uv_iosync

```
Assertion failed: (errno == EINTR), function uv__io_poll, file kqueue.c, line 279.
/nix/store/0y3vzjqz42dmyasywgr6ipcfb0nwdzvy-stdenv-darwin/setup: line 1827: 12919 Abort trap: 6              pnpm install --force --ignore-scripts --registry="$NIX_NPM_REGISTRY" --frozen-lockfile
```

Don't have time yet to investigate more, but maybe latest pnpm changes in nixpkgs are unstable on darwin.

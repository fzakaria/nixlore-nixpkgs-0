From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nezha-theme-user: 2.0.1 -> 2.2.1; switch to pnpm
Date: Tue, 16 Jun 2026 06:03:49 +0000
Message-ID: <532196.c4715477705@nixpkgs.nixlore.dev>
In-Reply-To: <532196@nixpkgs.nixlore.dev>
References: <532196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532196#issuecomment-4715477705
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin builds are still failing on GHA #525627
```
/nix/store/0y3vzjqz42dmyasywgr6ipcfb0nwdzvy-stdenv-darwin/setup: line 1826: 12195 Killed: 9                  pnpm install --force --ignore-scripts --registry="$NIX_NPM_REGISTRY" --frozen-lockfie
```

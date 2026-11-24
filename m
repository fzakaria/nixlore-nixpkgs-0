From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: run cargo update
Date: Tue, 24 Nov 2026 18:06:55 +0000
Message-ID: <589516.r6044736602@nixpkgs.nixlore.dev>
In-Reply-To: <589516@nixpkgs.nixlore.dev>
References: <589516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589516#pullrequestreview-6044736602
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] Builds
- [x] runs
- [x] tests pass
- [x] cargo-audit is innocuous  

Warns of four things: [`nix-nar` advisory](https://rustsec.org/advisories/RUSTSEC-2026-0425) (doesn't apply), [`url` advisory](https://rustsec.org/advisories/RUSTSEC-2026-0592) (pretty sure doesn't apply), [backoff unmaintained ](https://rustsec.org/advisories/RUSTSEC-2025-0012), [instant unmaintained](https://rustsec.org/advisories/RUSTSEC-2024-0384). Which is fine. 

Built a couple FODs with it and was fine.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>

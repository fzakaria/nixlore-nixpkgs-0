From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] libz: drop
Date: Thu, 03 Dec 2026 17:21:01 +0000
Message-ID: <597089.c7386365786@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089#issuecomment-7386365786
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilt everything on x64 linux. Failures: 

- python3Packages.pcre2-py: transititve dependency is broken
- pokemmo: unable to fetch source
- [git-chain](https://hydra.nixos.org/job/nixpkgs/unstable/git-chain.x86_64-linux): failing on hydra due to the great Rust devendoring
- grayjay: Fetching CEF failed

All others built fine.

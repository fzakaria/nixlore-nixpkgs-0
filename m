From: "cschmatzler" <cschmatzler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.15.29 -> 1.0.10
Date: Sun, 02 Nov 2025 12:13:41 +0000
Message-ID: <457565.c3477914318@nixpkgs.nixlore.dev>
In-Reply-To: <457565@nixpkgs.nixlore.dev>
References: <457565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457565#issuecomment-3477914318
X-GitHub-Login: cschmatzler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does start on `aarch64-darwin` for me as well.
It does not on `x86_64-linux`. I also did not have `bun` installed separately; I did now for testing and it still points to 1.3.0, however.
```
nixos-config  @main 298b  m:2 st:1 +7/-6
❯❯❯ bun --version
1.3.1

nixos-config  @main 298b  m:2 st:1 +7/-6
❯❯❯ opencode
Bun is a fast JavaScript runtime, package manager, bundler, and test runner. (1.3.0+b0a6feca5)
```

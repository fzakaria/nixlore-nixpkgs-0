From: "arpd" <arpd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Thu, 30 Apr 2026 13:26:10 +0000
Message-ID: <507531.c4352839836@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4352839836
X-GitHub-Login: arpd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also affects `zsh`, the `checkPhase` for `direnv-2.37.1` will hang indefinitely during:
```
[1/0/13 built, 1 copied (8.3 MiB), 2.4 MiB DL] building direnv-2.37.1 (checkPhase): zsh ./test/direnv-test.zsh
```

From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake: SIGILL on x86_64
Date: Sun, 17 May 2026 06:15:51 +0000
Message-ID: <520396.c4469567081@nixpkgs.nixlore.dev>
In-Reply-To: <520396@nixpkgs.nixlore.dev>
References: <520396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520396#issuecomment-4469567081
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tagging the right people. I apparently ended up mistyping the package name or so.

Anyways, here is the output with available compiler, with the same `CMakeLists.txt` as above:

```bash
$ nix shell nixpkgs#cmake nixpkgs#gnumake nixpkgs#gcc
$ cmake .
fish: Job 1, 'cmake .' terminated by signal SIGILL (Illegal instruction)
```

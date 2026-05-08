From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.11 -> 1.3.13
Date: Fri, 08 May 2026 08:58:29 +0000
Message-ID: <508770.c4405120652@nixpkgs.nixlore.dev>
In-Reply-To: <508770@nixpkgs.nixlore.dev>
References: <508770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508770#issuecomment-4405120652
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this change, opencode refuses to launch on at least two WSL machines:
```
Bisecting: 1 revision left to test after this (roughly 1 step)
[ede7a04c7ae52bfc797a963f6bcf82bc56ed760f] bun: 1.3.11 -> 1.3.13 (#508770)
$ nix run .#opencode -- --version
fish: Job 1, '/nix/store/7i4bcskcq8mvdm4hqygy…' terminated by signal SIGSEGV (Address boundary error)
```

Not sure exactly why.

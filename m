From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bun segfaults in wsl2
Date: Sun, 24 May 2026 13:38:10 +0000
Message-ID: <520383.c4528898625@nixpkgs.nixlore.dev>
In-Reply-To: <520383@nixpkgs.nixlore.dev>
References: <520383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4528898625
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binary cache version also fails on native Linux on a ten-years-ish old machine.

ETA: `bun` is not a runtime dependency of opencode, but if I try it, I also get a failure. 

On the other hand, it is SIGILL not SIGSEGV (both for opencode and bun)

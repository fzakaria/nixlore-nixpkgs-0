From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghidra: 12.0.4 -> 12.1.2
Date: Sat, 06 Jun 2026 19:55:11 +0000
Message-ID: <522475.c4640199101@nixpkgs.nixlore.dev>
In-Reply-To: <522475@nixpkgs.nixlore.dev>
References: <522475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522475#issuecomment-4640199101
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Friendly ping on this one. Upstream has since shipped 12.1.2, and 11.4.2 is still what `nixos-25.11` ends up with. Any plans to rebase this to 12.1.2, or would you welcome help getting it across the line?
> 
> Happy to test the build on `nixos-25.11` (x86_64-linux) once the version is bumped, and to do the same for `ghidra-bin` if a separate `-bin`-only PR would be easier to land in the meantime. But full disclosure: NixOS is pretty new to me.

I'm building 12.1.2 right now. The PR should be updated in the next 30 min or so once I confirm it works. I don't know what you mean by testing on `nixos-25.11`. You would be testing this branch and it will get merged into `nixos-unstable` first. If you run into any issues let me know. I've done some testing on 12.1.

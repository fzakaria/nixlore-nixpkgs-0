From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] man-pages: 6.16 -> 6.17, split outputs, add passthru test
Date: Sat, 28 Feb 2026 10:05:15 +0000
Message-ID: <490910.c3976779724@nixpkgs.nixlore.dev>
In-Reply-To: <490910@nixpkgs.nixlore.dev>
References: <490910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490910#issuecomment-3976779724
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re putting the `man` output first: If I'm not missing anything, I'd say this would be a reasonable exception to the "binaries first" convention. Maybe it warrants a release note?

I was thinking `bin` could maybe be a bit more intuitive to consumers of the binaries, but then `out` would be empty if we wanna keep that as a catch-all like the manual recommends.

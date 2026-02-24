From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: 3.1.1 -> 3.1.3
Date: Tue, 24 Feb 2026 15:44:46 +0000
Message-ID: <493448.c3953030692@nixpkgs.nixlore.dev>
In-Reply-To: <493448@nixpkgs.nixlore.dev>
References: <493448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493448#issuecomment-3953030692
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Intriguing. I could not reproduce the failure.
> 
> [EDIT] I ~am trying~ tried on my x86_64 Darwin machine. It's building there too. I'm not particularly inclined to fix something that was somehow temporary, though from the perspective of reproducible builds this doesn't feel great.

Probably it's the same as with `bruno`, that used [Homebrew provided giflib](https://github.com/NixOS/nixpkgs/pull/319938#issuecomment-2171872824) by the canvas dependency.

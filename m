From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity: 1.11.3 -> 1.11.5
Date: Sun, 23 Nov 2025 17:18:41 +0000
Message-ID: <464198.c3568168241@nixpkgs.nixlore.dev>
In-Reply-To: <464198@nixpkgs.nixlore.dev>
References: <464198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464198#issuecomment-3568168241
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My point is that bash is the right tool for most update scripts in nixpkgs. And this is one of those cases. It's an established pattern:

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22updateScript%20%3D%20%22&type=code

There is nothing complex or difficult that would require using something more than bash. It is simple and straightforward (HTTP + JSON). I wouldn't write a website in bash, but I would write an update script in bash.

The only non-obvious part to me is "Why we need parse it from url rather than read it from API?" and it would be good to put a comment explaining that. The rest seems self-explanatory. I don't think anybody except us 2 (ignoring AIs) will likely ever read this file again.

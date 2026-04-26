From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: sigsuspend autoconf probe fails in new darwin stdenv sandbox
Date: Sun, 26 Apr 2026 01:14:38 +0000
Message-ID: <513543.c4320972564@nixpkgs.nixlore.dev>
In-Reply-To: <513543@nixpkgs.nixlore.dev>
References: <513543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513543#issuecomment-4320972564
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm on my laptop and desktop that with the workaround proposed, `zsh` is working for me again. Since I layer many other things on top (starship, iTerm2 support), I haven't ruled out yet some evil interaction between these bits. Bash was unaffected.

From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clr-loader: 0.2.7 -> 0.2.10 + it and pythonnet to use .NET SDK 10
Date: Mon, 16 Feb 2026 15:22:29 +0000
Message-ID: <486605.c3909057662@nixpkgs.nixlore.dev>
In-Reply-To: <486605@nixpkgs.nixlore.dev>
References: <486605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486605#issuecomment-3909057662
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood I doubt clr-loader is ever used outside of pythonnet, so for now splitting it in two commits is unnecessary work.

If you are interested in background, the whole reason why these two packages are separate is that when you are using Python from .NET you don't need clr-loader because CLR is already loaded, so pythonnet supports slightly more obscure platforms than pythonnet + clr-loader.

P.S. I am one (of two) maintainers of both in the upstream.

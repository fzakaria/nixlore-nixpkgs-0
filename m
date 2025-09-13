From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: include dir / idirafter ordering confusion
Date: Sat, 13 Sep 2025 12:03:27 +0000
Message-ID: <442465.c3288180327@nixpkgs.nixlore.dev>
In-Reply-To: <442465@nixpkgs.nixlore.dev>
References: <442465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442465#issuecomment-3288180327
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use `NIX_DEBUG=1` you'll see the flags passed to the unwrapped Clang by the wrapper, separated out by whether it added them or not.  It might be helpful if you could show what the wrapper is currently passing, and what it should be passing, for your example.

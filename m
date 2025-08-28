From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.13-pyliblo3
Date: Thu, 28 Aug 2025 14:49:50 +0000
Message-ID: <437077.c3233815098@nixpkgs.nixlore.dev>
In-Reply-To: <437077@nixpkgs.nixlore.dev>
References: <437077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437077#issuecomment-3233815098
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did a git bisect, this was caused by commit [7af9590](https://github.com/NixOS/nixpkgs/commit/7af959061daea89c79c1eeb8d9e95160d28fe6b6). It seems pyliblo3 is not compatible with cython 3.1.x, there's a relevant PR [gesellkammer/pyliblo3#15](https://github.com/gesellkammer/pyliblo3/pull/15), but no release including it as of yet, so nixpkgs will probably need to carry a patch for it?

We could just update pyliblo to an unstable version as well right now.

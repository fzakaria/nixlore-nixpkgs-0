From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python{313,314}Packages.pendulum: fix the build on Darwin
Date: Sat, 04 Jul 2026 18:20:10 +0000
Message-ID: <538441.c4883373661@nixpkgs.nixlore.dev>
In-Reply-To: <538441@nixpkgs.nixlore.dev>
References: <538441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538441#issuecomment-4883373661
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't use such a convoluted commit message.

Please argue why we don't accept such a commit message within the rules of nixpkgs contribution guidelines, else I would consider it a stylistic nit, which we don't allow.

With that being said:

> See [NixOS/ofborg#automatic-building](https://github.com/NixOS/ofborg?rgh-link-date=2026-07-04T18%3A12%3A09Z#automatic-building) which explicitly documents this format, too.



This was indeed the default with ofborg, because it expanded the shell-style braces. Nowaydays I care much less about the ofborg results, so we can in practice let go and just use `python3Packages`. In practice you are touching all package sets from `python311Packages` to `python315Packages` and we don't list those either.

So unless a fix is package set specific, lets' stick with `python3Packages` and update the contributing guide accordingly. WDYT?

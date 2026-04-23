From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools: 80.10.1 -> 82.0.1
Date: Thu, 23 Apr 2026 21:08:57 +0000
Message-ID: <512903.c4308113555@nixpkgs.nixlore.dev>
In-Reply-To: <512903@nixpkgs.nixlore.dev>
References: <512903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512903#issuecomment-4308113555
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a very breaking update and we cannot just apply it without a lot of work.
> 
> https://github.com/pypa/setuptools/blob/main/NEWS.rst#v8200

Yeah... I'm realising that now, e.g. https://github.com/html5lib/html5lib-python/issues/593

As I said above, typing stubs can't be bumped now _without_ setuptools 82 :/

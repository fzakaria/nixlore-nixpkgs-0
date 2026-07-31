From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookorbit: init at 2.8.1, nixos/bookorbit: init module
Date: Fri, 31 Jul 2026 22:33:43 +0000
Message-ID: <531375.c5148025721@nixpkgs.nixlore.dev>
In-Reply-To: <531375@nixpkgs.nixlore.dev>
References: <531375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531375#issuecomment-5148025721
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the `bookPath` option, removed the hack for `__structuredAttrs` since [it's now fixed](https://github.com/NixOS/nixpkgs/pull/528517) and remove a bunch of leftover from debugging in the tests.

From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: fex
Date: Wed, 04 Feb 2026 20:59:50 +0000
Message-ID: <486904.c3849715404@nixpkgs.nixlore.dev>
In-Reply-To: <486904@nixpkgs.nixlore.dev>
References: <486904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486904#issuecomment-3849715404
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll look into the manpages including the date at least, not sure about the jemalloc stuff.

In addition there's also an intended impurity in that it will auto-detect the machine's page size and only run the checkPhase on 4K pagesize machines. This is because on 16K running tests doesn't work at all (due to jemalloc) and I wanted to keep the package building on all pagesize systems while running tests where possible.

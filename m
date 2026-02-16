From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for zlib
Date: Mon, 16 Feb 2026 13:04:16 +0000
Message-ID: <490999.c3908395238@nixpkgs.nixlore.dev>
In-Reply-To: <490999@nixpkgs.nixlore.dev>
References: <490999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490999#issuecomment-3908395238
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * However I did find 1 package in Nixpkgs that relies on the existence of a `libz.so` and `libz.a`, where the existence of the latter in a separate output makes the closure penalty of it to the rest of Nixpkgs as less severe as possible.
> 
> We can always use pkgsStatic.zlib directly which might need a bit longer to compile but makes it easier for everything else.

See:

- https://github.com/NixOS/nixpkgs/pull/490632#issuecomment-3904286091

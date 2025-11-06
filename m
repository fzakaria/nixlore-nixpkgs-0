From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: pin python-websockets at 12.0 and disable problematic tests
Date: Thu, 06 Nov 2025 22:01:38 +0000
Message-ID: <458241.c3499551988@nixpkgs.nixlore.dev>
In-Reply-To: <458241@nixpkgs.nixlore.dev>
References: <458241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458241#issuecomment-3499551988
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's unfortunate that we need to pin `python-websocket` here... But if it is our only choice, then let's do it.

There are some substantial behavioral and API differences between 12.0 and 15.0.1. I tried applying some patches and disabling tests, but it wasn't enough. Tests were failing all over the place.

> Is the package failing to build without it? Any issue upstream discussing supporting a more recent version?

Yes. Pinning was my last resort.

See https://github.com/lexiforest/curl_cffi/issues/659

> Also, your first and third commit messages are missing the `python3Packages.curl-cffi: ` prefix.

Nice catch. Fixed.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape: Add missing dependencies
Date: Mon, 29 Dec 2025 09:22:42 +0000
Message-ID: <474995.c3695944774@nixpkgs.nixlore.dev>
In-Reply-To: <474995@nixpkgs.nixlore.dev>
References: <474995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474995#issuecomment-3695944774
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also wanted to add `boost_stacktrace_backtrace` but it is only available in `boost177`.

When I tried comparing the sources to `boost178`, I was not able to figure out why the 1.78 lacks the library – the [component itself](https://github.com/boostorg/stacktrace/compare/boost-1.77.0...boost-1.78.0) did not change and I did not see anything even slightly related in the [general diff](https://github.com/boostorg/boost/compare/boost-1.77.0...boost-1.78.0).

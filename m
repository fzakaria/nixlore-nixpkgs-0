From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.s390x.hello
Date: Fri, 25 Jul 2025 19:49:20 +0000
Message-ID: <428260.c3120141654@nixpkgs.nixlore.dev>
In-Reply-To: <428260@nixpkgs.nixlore.dev>
References: <428260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428260#issuecomment-3120141654
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect landed on commit c3afdec4e8cce6ddbaf88d3d1bff1da05aa27dd3 `cc-wrapper: enable frame pointers by default.`. I think it's "expected" and we should back out `s390x` from it.

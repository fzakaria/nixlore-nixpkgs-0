From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.gss: fix build
Date: Sun, 07 Sep 2025 20:44:48 +0000
Message-ID: <436189.c3264030926@nixpkgs.nixlore.dev>
In-Reply-To: <436189@nixpkgs.nixlore.dev>
References: <436189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436189#issuecomment-3264030926
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, gss uses a vendored gnulib copy. However this copy is also dated August 2022, so after the discussion.

It would be nice if we could try building with a more recent gnulib, but it does not seem easy to reproduce the steps done to create the gss release tarball, which determines the gnulib version used. Swapping out the gnulib src is also not easy (at least with the paths I tried).

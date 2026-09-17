From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gerbera: 3.0.0 -> 3.2.1
Date: Thu, 17 Sep 2026 19:30:45 +0000
Message-ID: <555878.c5720054634@nixpkgs.nixlore.dev>
In-Reply-To: <555878@nixpkgs.nixlore.dev>
References: <555878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555878#issuecomment-5720054634
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> anyway wouldn't it be better to instead patch it by applying [gerbera/gerbera#3889](https://github.com/gerbera/gerbera/pull/3889) like gentoo https://gitweb.gentoo.org/repo/gentoo.git/tree/net-misc/gerbera/gerbera-3.2.1.ebuild

that's what I tried initially, and when it turned out that there wasn't a single PR to fix the build, I didn't want to deal with it. the PR you referenced doesn't fix it either by itself, however, researching the gentoo thread turned up a second PR, which in combination fixes the build, so I retargeted this update

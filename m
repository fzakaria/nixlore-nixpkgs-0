From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: fix errors building with Clang 23
Date: Wed, 25 Nov 2026 21:13:04 +0000
Message-ID: <593134.c7174770391@nixpkgs.nixlore.dev>
In-Reply-To: <593134@nixpkgs.nixlore.dev>
References: <593134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593134#issuecomment-7174770391
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s Kyua …. My dev branch is testing another attempt at https://github.com/NixOS/nixpkgs/pull/238993, so it doesn’t build Kyua. I’ll work on a fix and confirm Apple’s libiconv also builds.

Edit: Nope, random test failure. That’s not good, but it’s probably not the issue.

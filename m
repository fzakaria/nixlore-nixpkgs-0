From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: fix errors building with Clang 23
Date: Wed, 25 Nov 2026 19:08:02 +0000
Message-ID: <593134.c7171863804@nixpkgs.nixlore.dev>
In-Reply-To: <593134@nixpkgs.nixlore.dev>
References: <593134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593134#issuecomment-7171863804
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any way I can reproduce this failure? Building on top of https://github.com/NixOS/nixpkgs/pull/562683 fails on transitive dependencies of pango deep in the dependency tree for me.

What’s failing to build? I’ve opened a few other PRs to fix Clang 23 issues, but none of those were Pango dependencies as far as I know.

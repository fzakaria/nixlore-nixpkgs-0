From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] pkgsMusl.which: fix build
Date: Sun, 11 Jan 2026 16:12:40 +0000
Message-ID: <477577.c3734914480@nixpkgs.nixlore.dev>
In-Reply-To: <477577@nixpkgs.nixlore.dev>
References: <477577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477577#issuecomment-3734914480
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more research, I found the comment originates from an old version of getopt.h from gnulib. The comment was removed in gnulib with commit https://github.com/coreutils/gnulib/commit/1c64ecc467eb219cc70be133d3b17cc6eeea1369#diff-acd0cc21a35657b5071913f8865087c0c0598e701419d32036c7dcfbf22e29bdL148 from 2004...

From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: fix errors building with Clang 23
Date: Wed, 25 Nov 2026 18:52:11 +0000
Message-ID: <593134.r6063172309@nixpkgs.nixlore.dev>
In-Reply-To: <593134@nixpkgs.nixlore.dev>
References: <593134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593134#pullrequestreview-6063172309
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Is there any way I can reproduce this failure? Building on top of https://github.com/NixOS/nixpkgs/pull/562683 fails on transitive dependencies of pango deep in the dependency tree for me.

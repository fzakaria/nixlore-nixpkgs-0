From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsnav: fix build
Date: Sat, 14 Nov 2026 16:49:50 +0000
Message-ID: <588267.c6880962224@nixpkgs.nixlore.dev>
In-Reply-To: <588267@nixpkgs.nixlore.dev>
References: <588267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588267#issuecomment-6880962224
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to add a patch, since we will eventually remove GCC 15. The patch should be as simple as removing the declaration and implementation of `lerp` in https://github.com/jtsiomb/fsnav/blob/master/src/vmath/vmath.h / `vmath.inl`

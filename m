From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add gettext to nativeBuildInputs
Date: Sat, 28 Feb 2026 19:38:39 +0000
Message-ID: <493023.r3870734121@nixpkgs.nixlore.dev>
In-Reply-To: <493023@nixpkgs.nixlore.dev>
References: <493023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493023#pullrequestreview-3870734121
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Increases the NAR serialisation size of the glibc store-path from 29.0M to 33.5M (~13% increase / 4.5M).

I think this is still acceptable for working messages and a bunch of the locale defs are already in glibc.out.

We may want to revisit where all of that ends up (i.e. which output), but this is good enough to go IMHO.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>

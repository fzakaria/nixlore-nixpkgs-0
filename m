From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: use jemalloc from Nixpkgs
Date: Thu, 07 May 2026 07:01:56 +0000
Message-ID: <517400.c4394843325@nixpkgs.nixlore.dev>
In-Reply-To: <517400@nixpkgs.nixlore.dev>
References: <517400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517400#issuecomment-4394843325
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bengsparks up to you how you'd like to proceed here then, I think. We could restrict it to just the platforms upstream uses the dependency on, but that means if they broaden that in future, it'll be easy for subtle jemalloc issues to creep in. Alternatively, we leave it unconditional, accept an unnecessary build dependency for some platforms, but have less to worry about if they broaden it. (I would not recommend the middle ground of checking for Linux rather than copying upstream's list of platforms, as that leaves others unfixed and users of less common platforms have enough breakage to deal with.)

No strong opinion on my side.

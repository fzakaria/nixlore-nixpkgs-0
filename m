From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: fix cygwin build
Date: Sat, 03 Jan 2026 16:47:14 +0000
Message-ID: <476288.c3707188391@nixpkgs.nixlore.dev>
In-Reply-To: <476288@nixpkgs.nixlore.dev>
References: <476288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476288#issuecomment-3707188391
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you saying a future version of gettext will contain this patch? (I wasn't sure whether gettext is part of gnulib.)

Yeah, it should do.  gettext has several copies of gnulib embedded in it.

I did look at various ways of updating gnulib in a similar way to how we deal with config.guess, but it's quite a bit more complicated.

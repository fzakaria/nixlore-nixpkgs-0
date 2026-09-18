From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] wgnord: 0.2.1 -> 0.2.2
Date: Fri, 18 Sep 2026 02:47:15 +0000
Message-ID: <564414.c5724403509@nixpkgs.nixlore.dev>
In-Reply-To: <564414@nixpkgs.nixlore.dev>
References: <564414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564414#issuecomment-5724403509
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by #564417. This bot backport fails evaluation with `undefined variable 'novalkun'` because `release-26.05`'s maintainer-list does not contain `novalkun` yet; the manual backport includes the maintainer-list addition from #562592.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: split man output
Date: Thu, 22 Jan 2026 14:15:44 +0000
Message-ID: <482681.c3784631358@nixpkgs.nixlore.dev>
In-Reply-To: <482681@nixpkgs.nixlore.dev>
References: <482681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482681#issuecomment-3784631358
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can I ask why?

Reduce closure size.

> Also this has unrelated commits.

I was almost sure I was gonna split the `bin` output of `zfs` as well, and for that the easysnap commits were necessary. Since they are very simple and they don't break the build and they are justified in any case, I think no body would mind to keep them.

From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poppler: 25.10.0 -> 26.06.0
Date: Sun, 21 Jun 2026 09:44:32 +0000
Message-ID: <521663.c4761563364@nixpkgs.nixlore.dev>
In-Reply-To: <521663@nixpkgs.nixlore.dev>
References: <521663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521663#issuecomment-4761563364
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Hythera Are you sure [3df41bb](https://github.com/NixOS/nixpkgs/commit/3df41bb50f03cf8156c71ad4ddd1ff22f6c37641) fixes scribus? I tried building it after applying your changes on top of master and got

Commit 3df41bb50f03cf8156c71ad4ddd1ff22f6c37641 only fixed Scribus for poppler `26.05.0`. I've marked it with `[failing]` yesterday to imply it's currently not building anymore with the latest update.
> EDIT: Also, why not update to 1.7.4?

Version `1.7.4` doesn't really seem to be released yet. I can't find any files on the mirror right now. There is an [upstream patch](https://github.com/scribusproject/scribus/commit/2b9405a00a96a09e0183190ddc9f83d44963d4e0) for fixing the build with poppler 26.06.0 but it currently seems a little bit annoying to apply since it has some EOL issues for me.

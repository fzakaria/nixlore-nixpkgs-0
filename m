From: "MementoMortes" <MementoMortes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weston: sddm not starting up with wayland following 15.0.0 update
Date: Mon, 09 Mar 2026 11:12:52 +0000
Message-ID: <496361.c4022997033@nixpkgs.nixlore.dev>
In-Reply-To: <496361@nixpkgs.nixlore.dev>
References: <496361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496361#issuecomment-4022997033
X-GitHub-Login: MementoMortes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I've contacted the maintainer of weston and he's planning to "wait a few more weeks" for a bug-fix release containing the fix for this issue to see if more issues come up.

> I don't have a time date in mind (could be April but I don't know atm), so if you want that today best would to be use the changes from that MR. Technically all fixes that get back into Weston 15 are backports: some are trivial (just a rebase on top of release branch) and some do require some work.
>
> I believe this should be just a rebase so patch should apply cleanly on 15.0 release branch so you should be able to pick up.

So unless you want to wait for an official fix, a backport would probably make sense for the moment.

All backport related merge requests are referenced here:
- https://gitlab.freedesktop.org/wayland/weston/-/merge_requests/?sort=created_date&state=merged&label_name%5B%5D=Backport%20to%20Weston%2015&first_page_size=20

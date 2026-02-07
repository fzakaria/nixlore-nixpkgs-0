From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: don't pull qtbase into cross-compiled builds
Date: Sat, 07 Feb 2026 17:23:47 +0000
Message-ID: <487060.c3864898336@nixpkgs.nixlore.dev>
In-Reply-To: <487060@nixpkgs.nixlore.dev>
References: <487060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487060#issuecomment-3864898336
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've rebased it onto `master` but changing the target on GitHub is no longer available for me.

Uh-oh! Sometimes it's best to rebase onto a merge-base of `master`, `staging-next` and `staging` -- that way there won't be any stray commits, no matter what the target branch is.  If you can't change the target branch, it might help to change the pull request to draft state.
Otherwise, I'm out of ideas (short of closing and recreating the pull request, of course). Maybe someone else has an idea.

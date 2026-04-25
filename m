From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] zellij: 0.43.1 -> 0.44.1
Date: Sat, 25 Apr 2026 07:31:32 +0000
Message-ID: <513117.c4318458422@nixpkgs.nixlore.dev>
In-Reply-To: <513117@nixpkgs.nixlore.dev>
References: <513117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513117#issuecomment-4318458422
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm... I just had a look at the commit messages and they are picked from commits that are not in nixpkgs.
I am wary about whether this is the way.

Both commits are cherry-picked from `master`. Only the first commit was changed to include the updated rust version and a comment for why it was pinned.

The situation right now is that it works on `unstable`, and should soon work on `stable` too. This backport isn't required to fix the build as the build is already fixed on `release-25.11` with the revert so it'll only take a few days until it'll land in the `stable` channels.

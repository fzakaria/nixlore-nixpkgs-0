From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] postgresqlPackages.vectorchord: remove useFetchCargoVendor
Date: Sat, 13 Sep 2025 17:58:41 +0000
Message-ID: <442678.c3288688254@nixpkgs.nixlore.dev>
In-Reply-To: <442678@nixpkgs.nixlore.dev>
References: <442678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442678#issuecomment-3288688254
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't the above review be non-blocking since the commit has `Not-cherry-picked-because`?

No, it should not. It is important to let reviewers know that there is a commit in here *that must be reviewed manually*. Otherwise, they will go through a backport PR and say "alright, no blocking review means all changes have been backported cleanly, *which means they were reviewed already*".

This blocking review is **never** an indication that anything is wrong with this PR. It is an indication that reviewer attention is needed.

(also, it's really hard to actually implement *some* of these reviews as blocking, but not others, because they can't be switched between the two states)

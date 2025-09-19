From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma-language-server: init at 6.16.2
Date: Fri, 19 Sep 2025 05:01:38 +0000
Message-ID: <444038.c3310568297@nixpkgs.nixlore.dev>
In-Reply-To: <444038@nixpkgs.nixlore.dev>
References: <444038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444038#issuecomment-3310568297
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the information! Just to clarify, if I want to update the package, will I always need to wait a few days for a maintainer to review a few adjusted hashes? I completely understand if that’s the standard protocol, but I was wondering if there’s any way to streamline or expedite that process, for the sake of the user.

The word maintainer is a bit misleading here (to what it's used in nixpkgs vs GitHub)
In the current state you need a person with commit permission on the repo to be able to get it merged. 
For the package itself you are the maintainer (according `meta.maintainers`).
And it's very reasonable that not every package maintainer has commit permission (maintainer according GitHub) 🙂.

The flows do not really differ on the type of change (despite a special case, see later).

Some PR track more attention and get merged within few hours, others sit for few days.
The more users the package has the better is the attention.


FYI: as the package is in `pkgs/by-name` the nixpkgs-merge-bot could be used for merging version bumps PRs of r-ryantm; tho the bot then might need a bit of time to pick up the changed version (larger queue of version bumps and you might want to be aware of the bots logs for the first 1-2 bumps).

What fits the best for you is likely a personal thing and you will figure out quite fast (me in person I prefer my own prs as I am receiving a notification for releases the packages I maintain in nixpkgs anyways)

As the maintainer topics here are a bit offtopic for the PR, I suggest if there are more questions that are not described in the docs, a discourse thread could be used for clarification

From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.143.1 -> 1.144.1
Date: Wed, 01 Oct 2025 04:02:29 +0000
Message-ID: <447599.c3354643980@nixpkgs.nixlore.dev>
In-Reply-To: <447599@nixpkgs.nixlore.dev>
References: <447599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447599#issuecomment-3354643980
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also
- title conventions apply to both PRs and commits -- rename your commit (also CI uses commit titles to find out what to build)
- the correct format is `PACKAGE: OLDVERSION -> NEWVERSION` (substitute as needed)
- squash all your commits into one: replacing just two strings doesn't need 3 or 4 commits

may `git rebase -i` be with you

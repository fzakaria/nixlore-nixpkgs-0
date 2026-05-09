From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Sat, 09 May 2026 19:06:35 +0000
Message-ID: <513224.c4413444301@nixpkgs.nixlore.dev>
In-Reply-To: <513224@nixpkgs.nixlore.dev>
References: <513224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224#issuecomment-4413444301
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add a bit; I understand the current intended boundary;
Merge bot checks whether nixpkgs' rules for merging are satisfied and hands off to GitHub for the rest.

But imo that causes unintuitive/unexpected behavior.
As a user you call the "Merge" bot, not the "GitHub auto-merge enable" bot, so you do expect it to be a one-stop-shop.

It's fine ofc that it's not literally doing the merging itself or anything, but the current experience is confusing

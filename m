From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sat, 09 Aug 2025 22:19:50 +0000
Message-ID: <428076.r3103324508@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#pullrequestreview-3103324508
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can then still discuss in a follow up:
> * Do we want to keep or replace the concept of "minver"?
> * If we keep "minver": Do we need to Eval _with the exact minimum version_, at least sometimes?


Yes, that SGTM. My earlier feedback wasn't intended to be actioned in this PR, but this PR felt like the most relevant place to have the discussion.

 - I'm strongly in favour of removing the unmaintained `nix_2_3` package.
 - I'm neutral to bumping the minver.
 - I'd like the minver to get some eval testing, but in a separate PR.

Nits and discussion below:

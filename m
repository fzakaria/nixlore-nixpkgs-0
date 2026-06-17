From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: add mBornand as maintainer
Date: Wed, 17 Jun 2026 16:46:32 +0000
Message-ID: <532101.c4732995550@nixpkgs.nixlore.dev>
In-Reply-To: <532101@nixpkgs.nixlore.dev>
References: <532101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532101#issuecomment-4732995550
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whilst it's great to see some people step up to help, we need a committer on the package, or some sort of looser restrictions on being able to merge version-bump PR's.

I found it quite disappointing when I saw that the PR to mark the librewolf package as vulnerable was approved and merged so rapidly, but the PR to bump the package version was (and still is) being delayed for no reason, even after multiple comments and approvals. 

[librewolf-unwrapped: 151.0.2-1 -> 152.0-1](https://github.com/NixOS/nixpkgs/pull/527571) - unmerged after 2 weeks
[librewolf-bin-unwrapped: 151.0.1-2 -> 152.0-1](https://github.com/NixOS/nixpkgs/pull/531055) - unmerged after a week

[librewolf: mark with knownVulnerabilities](https://github.com/NixOS/nixpkgs/pull/531706) - merged on the same day?

The way to solve this would be of course to have a committer on the team. not sure what the steps are to get something like that rolling.

marking the package as vulnerable has also hurt the userbase of the librewolf nix package by a considerable amount. considering that every user who wants to use it now has to build it from source, me (and i am assuming many others) are stuck wondering what to do next. the librewolf-bin package exists, but is also marked vulnerable. to add to that, the librewolf-bin package also has other issues and isn't actually recommended for use: https://github.com/NixOS/nixpkgs/pull/518061#issuecomment-4422151303

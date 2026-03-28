From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: 8.4.1.25072401 -> 8.5.2.26010301-unstable-2026-03-27; add ulysseszhan as maintainer
Date: Sat, 28 Mar 2026 10:22:43 +0000
Message-ID: <504002.c4147793150@nixpkgs.nixlore.dev>
In-Reply-To: <504002@nixpkgs.nixlore.dev>
References: <504002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504002#issuecomment-4147793150
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I fixed a bunch of things! I also added myself as a maintainer because I cannot expect others to understand everything I did when packaging this.

Right now even redistributing games works (but not to non-desktop platforms because Ren'Py wants to download additional things to its installation dir for that). Also there is no more ignore-error hacks and no disabling Steam.

I need to add something to the update script to update `binSrc` and `binSrcArm`, but we can also wait until the upstream releases a new version.

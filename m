From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lgi: Backport fix for GLib 2.88
Date: Mon, 25 May 2026 17:41:52 +0000
Message-ID: <523825.c4536107136@nixpkgs.nixlore.dev>
In-Reply-To: <523825@nixpkgs.nixlore.dev>
References: <523825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523825#issuecomment-4536107136
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since 26.05 has branched off it would be nice if we could get this (which is basically a minimal fix AFAICT) merged and backported to fix the builds, and then do implement any changes to the source repository in a second PR targeting only _master_.
> That'd allow any potential changes (of the past 8 or so years) to first be tested via _nixos-unstable_ and then either end up in a release in 26.11 or via a backport if _glib_ compatibility (or something else) breaks before the next release.

Sounds reasonable.
Running nixpkgs-review...

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix: apply patches for GHSA-g3g9-5vj6-r3gj
Date: Tue, 07 Apr 2026 18:03:38 +0000
Message-ID: <507672.c4201181683@nixpkgs.nixlore.dev>
In-Reply-To: <507672@nixpkgs.nixlore.dev>
References: <507672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507672#issuecomment-4201181683
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @xokdvium: is there a particular reason the commit messages and filenames dropped the [CVE-2025-46416](https://github.com/advisories/GHSA-33x6-8x8r-9jpw) reference?
> 
> > This addresses CVE-2025-46416, a long-standing privilege
> > escalation that allowed a cooperating FOD/outside process to race
> > filesystem operations via abstract unix sockets.

We partially address. That's why switched to "hardening". To fully address this, we need to do this: https://github.com/Mic92/linux/tree/landlock-accept-scope in Linux.

From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Mon, 27 Apr 2026 14:01:12 +0000
Message-ID: <513348.c4327587808@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4327587808
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After identifying that the issue is likely with grotty (see below) I found an existing [thread on the upstream mailing list](https://lists.gnu.org/archive/html/groff/2026-03/msg00087.html) as well as an issue in the [upstream bug tracker](https://savannah.gnu.org/bugs/?68145).

Maybe for now we could just revert this commit? https://cgit.git.savannah.gnu.org/cgit/groff.git/commit/?id=732b07d4998bec1cc942481e7cf4e7287050c40b.

The reason this impact us more than other distros is because NixOS has the uniqueness of having very big manpages thanks to us having all option configurations rendered as `man 5 configuration.nix`.

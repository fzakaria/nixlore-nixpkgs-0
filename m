From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] GNOME updates 2026-01-24
Date: Mon, 16 Feb 2026 21:09:55 +0000
Message-ID: <488388.c3910530542@nixpkgs.nixlore.dev>
In-Reply-To: <488388@nixpkgs.nixlore.dev>
References: <488388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488388#issuecomment-3910530542
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fat-fingered that force push.
However, by trying to backport all the changes in the mentioned new PR, I came across a problem with libglycin. 

Since the last commit on release-25.11, being the backport of version change from 2.0.5 -> 2.0.7, quite some things have changed on master (see here: https://github.com/NixOS/nixpkgs/commits/master/pkgs/by-name/li/libglycin/package.nix).

Now, how shall one handle such a case in a backport? I did not find any documentation on that. Especially trying to backport something like this PR (https://github.com/NixOS/nixpkgs/pull/481377) does not seem that right to me. Shall I then just change the hash and version value and leave everything as is on release-25.11?

Looking forward to some clues that can lead me in the right direction and help me understand and learn :)

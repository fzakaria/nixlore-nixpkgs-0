From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sun, 18 Oct 2026 12:05:17 +0000
Message-ID: <543078.c6249702616@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#issuecomment-6249702616
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Raito did some great work on pushing nsresourced forward. Once this is implement, we can revisit unprivileged runs (which I'm also looking forward to).

@booxter while I have a dislike towards sleep as load-bearing part of tests, I'm OK with improving this in a follow-up change, so feel free to do what works better for you.

Re. comment nr. 2 from me, I'm mostly curious what I'm supposed to do on interactive runs :sweat_smile: 

In other words, while I'd like to get feedback from you on some things, merging and doing this in a second iteration is fine for me.

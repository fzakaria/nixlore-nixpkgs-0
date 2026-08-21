From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] tuigreet: 0.9.1 -> 0.11.0, switch to GitHub org
Date: Fri, 21 Aug 2026 05:29:09 +0000
Message-ID: <554907.c5365589694@nixpkgs.nixlore.dev>
In-Reply-To: <554907@nixpkgs.nixlore.dev>
References: <554907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554907#issuecomment-5365589694
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did this jump change the config format? If so, backporting seems unwise.

0.9.1 does not support a config whereas 0.11 does. tuigreet was previously configured via CLI flags and those remain supported. I don't remember changing any CLI flags.

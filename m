From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: disable C++ bindings for static FreeBSD cross builds
Date: Mon, 02 Feb 2026 20:31:37 +0000
Message-ID: <485688.c3837352562@nixpkgs.nixlore.dev>
In-Reply-To: <485688@nixpkgs.nixlore.dev>
References: <485688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485688#issuecomment-3837352562
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that static C++ compilation should be fixed instead of worked around. I spent a few hours debugging and this is as far as I got.

I tried bisecting when this broke to see what change caused it, but I got stuck debugging a seemingly unrelated build failure. I may take another look at that this week.

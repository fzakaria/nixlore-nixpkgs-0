From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: 2.84.4 -> 2.85.4; gjs: 1.84.2 -> 1.85.2
Date: Fri, 29 Aug 2025 22:40:41 +0000
Message-ID: <437764.c3238491664@nixpkgs.nixlore.dev>
In-Reply-To: <437764@nixpkgs.nixlore.dev>
References: <437764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437764#issuecomment-3238491664
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I was able to build this on 6067f89d09cd25856dea868d53f55fd2ce4838fc, if you cannot build this here you can probably first try reverting glib to 2.85.3 (then maybe you will need to bisect glib).

FYI these updates are development releases and it is very [unlikely](https://github.com/NixOS/nixpkgs/pull/402663#issuecomment-2836978775) for any of the `teams.gnome.members` to review these bumps (or cherry-picks for mozjs) outside a GNOME 49 PR...

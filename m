From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Sun, 30 Nov 2025 13:55:34 +0000
Message-ID: <464965.c3592569865@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3592569865
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Actually, I just tested `bin/wfica`, that's the only binary I have used, so far. I see the same error for `bin/selfservice`.
> 
> 
> 
> It seems like only `selfservice` needs webkitgtk to begin with. Not sure what this is doing, I always just use `wfica` to connect directly. Maybe we can avoid a lot of problems by just getting rid of `selfservice`, and thus all the insecure dependencies?

It's the main entry point for the application for logging in and then selecting machines to connect into

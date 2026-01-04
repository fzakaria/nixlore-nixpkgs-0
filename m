From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: install xdg-user-dirs{,-gtk} systemd units
Date: Sun, 04 Jan 2026 01:46:59 +0000
Message-ID: <476727.c3707522219@nixpkgs.nixlore.dev>
In-Reply-To: <476727@nixpkgs.nixlore.dev>
References: <476727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476727#issuecomment-3707522219
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for submitting this, I was wondering why I had to invoke `xdg-user-dirs` manually.

The code-refactoring changes should be split into its own following commit separate from the unit installation. 

In fact, I'd probably not even tackle the code refactoring in this PR since this is just about resolving the xdg-user-dirs regression. So I really recommend just reverting it so we can tackle refactorings later.

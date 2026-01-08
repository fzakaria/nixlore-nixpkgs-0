From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix on aarch64-darwin (all nix versions probably)
Date: Thu, 08 Jan 2026 11:00:12 +0000
Message-ID: <476794.c3723336292@nixpkgs.nixlore.dev>
In-Reply-To: <476794@nixpkgs.nixlore.dev>
References: <476794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476794#issuecomment-3723336292
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this with version 2.28 locally, but with version 2.32 I get exactly the same failure.

While looking at the log I've noticed this line, but I'm not sure if this is related to the issue or just noice.
```
/nix/var/nix/builds/nix-68111-2661222595/nix-shell-99938-0/rc: line 1: rm: command not found
```

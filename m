From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crowdsec-firewall-bouncer: use cscli from the nix store instead of /run/current-system/sw/bin
Date: Sat, 10 Jan 2026 09:24:44 +0000
Message-ID: <476312.c3732246477@nixpkgs.nixlore.dev>
In-Reply-To: <476312@nixpkgs.nixlore.dev>
References: <476312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476312#issuecomment-3732246477
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding this snippet (claude.ai generated) to my config solves the problem.

In your snippet, the only thing that I see different from the module is the reset of the `SystemCallFilter`.

> Am I the only one to have this error ? Can the workaround be improved ? Should it be up-streamed into nixpkgs ?

I use `nftables` so I did not encounter this error. In #459188, people seem to have used the module with `iptables` with success.
So before upstreaming this, I would prefer waiting to see if other people encounter the same error and also try to have a more localized solution (instead of removing all `SystemCallFilter`)

From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mstpd: 0.0.8 -> 0.1.0 (fixes nixosTests.containers-restart_networking)
Date: Fri, 30 Jan 2026 05:23:58 +0000
Message-ID: <476636.c3821874836@nixpkgs.nixlore.dev>
In-Reply-To: <476636@nixpkgs.nixlore.dev>
References: <476636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476636#issuecomment-3821874836
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Patryk27
> We don't need that bridge-stp thingie ....

I believe we do, but I think we should get it from [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/network-interfaces.nix#L41), instead of the conflicting one in the mstpd package.

In any case, I can confirm this PR fixed RSTP for me. Before including this PR I was getting old STP behavior (slow).

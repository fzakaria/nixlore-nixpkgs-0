From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec-firewall-bouncer: init module
Date: Thu, 23 Oct 2025 16:06:10 +0000
Message-ID: <446106.c3437850488@nixpkgs.nixlore.dev>
In-Reply-To: <446106@nixpkgs.nixlore.dev>
References: <446106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446106#issuecomment-3437850488
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anything I can do to help move this along?

I see nothing left to do code-wise, the only things left to advance this PR are mainly for people to review and then commit.

I have personnally tested both managed and unmanaged `nftables` modes successfully, but I have not tested the managed `iptables` mode (however, it should work since it is similar to the managed nftables mode).

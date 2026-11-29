From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: drop `/dev/net/tun` requirement for vm <-> container communication
Date: Sun, 29 Nov 2026 08:48:55 +0000
Message-ID: <512268.c7253349834@nixpkgs.nixlore.dev>
In-Reply-To: <512268@nixpkgs.nixlore.dev>
References: <512268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512268#issuecomment-7253349834
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @thadguidry!

> I would like to see this effort pivot to use Incus (the community fork of LXD). Which can manage VMs and Containers and a much easier configuration management.
>
> Happy to work on this draft with you going forward to build a robust container/vm template system for building and testing NixOS and NixPkgs.

I'm not familiar with Incus. I think this question is better suited for the @NixOS/test-driver team. You may also want to take a look at https://github.com/NixOS/nixpkgs/pull/589203, which looks like it's adopting a different VM runner (test.thing).

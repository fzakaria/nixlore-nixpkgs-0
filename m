From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Sun, 21 Sep 2025 11:41:16 +0000
Message-ID: <440943.c3315940115@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#issuecomment-3315940115
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I  don't think that necessary to do now, in part because I don't know if the expression is actually capable of creating a large stack.

I think it would be if we also expose this as a library function, right? I.e. if this gets called "further down" the stack.

> Fortunately the stack overflows only happen for large inputs and/or certain regular expressions

So, one reason I remembered this is that I managed to crash several Nix implementations on Darwin a few months back with a regex I wrote (that was way smaller than this) -- I don't know what it was since it was on the work machine of my previous employer.

Anyways, I cannot reproduce it with the IPv6 regex on the community builder. So if we test this with all supported Nix/Lix versions here and we're fine, then it's fine for me.

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] VM tests for Archlinux
Date: Sun, 29 Nov 2026 09:41:46 +0000
Message-ID: <589203.c7253934305@nixpkgs.nixlore.dev>
In-Reply-To: <589203@nixpkgs.nixlore.dev>
References: <589203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589203#issuecomment-7253934305
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [...] the existing test driver. It suffers from a lot of technical debt and accumulation of a rich feature set. I'm more interested into taking a step aside and build an alternative driver that can learn the lessons from the original test driver and supersede it at some point.
> 
> This sounds very black-or-white, but i share this sentiment to some extent. In the past it has not been easy to drop baggage and we're constantly (politely) defending against new features that are overly specialized. At the same time so many companies depend on the test driver, so it's not easy to really rethink stuff without breaking a lot.

Don't get me wrong, I know there's a lot to salvage and we have worked on it in the past as you know. The cost / benefit ratio is not really good I feel like.

> I am interested to be in the loop on new developments, of course. Thank you for mentioning the zulip thing - ~how to join? did not find a way after looking right now~ tried signing up but it somehow does not work. where can i ask for support?

I will ask to fix that, please wait for news early next week.

> What would be better or worse, if we switched to Incus (the fork of LXD) which can manage VMs and Containers in a more secure, feature rich way? Networking, Devices, Storage, etc. become easier to provision across VMs and Containers and could then later pull in Services.
> 
> Incus (LXD) removes the pain of mapping and config if you take a look. Easy command structure thats perfect to be wrapped if need be.
> 
> The other thing I'm thinking, is that by using Incus it might help towards better integration with Docker.sbx as it matures.
> 
> Thoughts?

What would be the purpose of integrating with Docker.sbx? I'm not sure I understand fully the motivations of reusing Incus which is a great piece of software but is oriented towards production workloads and this is a test driver. How do you tie those two together?

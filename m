From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.universal-pidff: add broken build targets
Date: Fri, 13 Feb 2026 08:39:15 +0000
Message-ID: <488572.c3895622381@nixpkgs.nixlore.dev>
In-Reply-To: <488572@nixpkgs.nixlore.dev>
References: <488572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488572#issuecomment-3895622381
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, @DaRacci
> 
> Don't worry, I think the best thing to do is ask for advice. i'd prefer your opinion on this, right? @GaetanLepage Is it limited to x86_64, or do you have any ideas on how to test it with aarch64? if you have idea ?
> 
> Best Regards

It should to the best of my knowledge at least function on other platforms, only way to really test that i know is to the have a piece of hardware the uses it like a moza wheel.

However it may be worth deprecating/removing the package since this module did end up getting upstreamed into the kernel and this package has been left around for usage of the dev version basically but isn't really needed tbh.

What would the process of deprecating a kernel module be, just dropping it completely or what?

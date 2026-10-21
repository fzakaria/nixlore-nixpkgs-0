From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Wed, 21 Oct 2026 11:38:06 +0000
Message-ID: <575192.c6314968182@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6314968182
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 28. I think we don't even need the framework-laptop-kmod any more, lts in nixos is 6.18 and that module is deprecated since 6.10.
> 
> It's not _deprecated_, but since 6.14[1](#user-content-fn-1-0124b5c0e6e8b2b3d8795a2ad0fc0516) the support landed on the Linux kernel mainline so removing it may make sense. Anyway, discussion about package removal should land in its own issue. Looking at commits referencing this issue I can count at least 4 people that are still using it 😄
> ## Footnotes
> 
>     1. https://community.frame.work/t/charge-levels-configurable-from-kde-userspace/69432/10 [↩](#user-content-fnref-1-0124b5c0e6e8b2b3d8795a2ad0fc0516)

Another thing too is that the framework kmod is being used in [nixos-hardware](https://github.com/NixOS/nixos-hardware/blob/efb6d0d5e2394c3c5416a18652808aba206c0988/framework/kmod.nix#L25), which was how I got affected by the same errors

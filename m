From: "ilovelinux" <ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Wed, 21 Oct 2026 09:15:33 +0000
Message-ID: <575192.c6312420318@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6312420318
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 28\. I think we don't even need the framework-laptop-kmod any more, lts in nixos is 6.18 and that module is deprecated since 6.10.

It's not _deprecated_, but since 6.14[^1] the support landed on the Linux kernel mainline so removing it may make sense. Anyway, discussion about package removal should land in its own issue. Looking at commits referencing this issue I can count at least 4 people that are still using it 😄 

[^1]: https://community.frame.work/t/charge-levels-configurable-from-kde-userspace/69432/10

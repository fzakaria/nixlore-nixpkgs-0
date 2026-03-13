From: "Xarianne" <Xarianne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_zen: 6.19.5 introduces severe AMD IOMMU boot regression
Date: Fri, 13 Mar 2026 12:45:24 +0000
Message-ID: <496329.c4054838757@nixpkgs.nixlore.dev>
In-Reply-To: <496329@nixpkgs.nixlore.dev>
References: <496329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496329#issuecomment-4054838757
X-GitHub-Login: Xarianne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a patch for that specific regression, and it has not been merged with upstream but hopefully it might happen soon. This is the link I gave to the Fedora Devs and Arch team when I reported the bug: https://lore.kernel.org/lkml/20260227080638.208693-1-lkml@antheas.dev/

A version of the patch above was applied by CachyOS, and it has now been applied by Fedora in kernel 6.19.7 as a result of me reporting that patch and attending their Fedora 44 release blocker call (I am one of their volunteer testers) Again I don't know if it has been applied upstream yet.

As revisions to that patch have happened, I don't know for sure if they applied exactly the one I linked above. But whatever version they applied, both kernels (the CachyOS one and the Fedora one) boot on my system.

One thing I was told during the call was that the Red Hat kernel maintainer J Forbes was going to try to make sure that the patch would be merged upstream for 7.0 at the very least.

As I was the one raising the issue with Arch and Fedora (which then caused this issue to be raised) I figured I'd give you the info I know. But at least until yesterday the patch was not applied upstream to either kernel 6.19 or 7.0.

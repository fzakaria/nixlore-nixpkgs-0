From: "zivarah" <zivarah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: git 2.51.2 -> 2.52.0
Date: Mon, 01 Dec 2025 02:04:17 +0000
Message-ID: <465178.c3594216152@nixpkgs.nixlore.dev>
In-Reply-To: <465178@nixpkgs.nixlore.dev>
References: <465178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465178#issuecomment-3594216152
X-GitHub-Login: zivarah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I don't think there's a need to skip 2.52.0. The workflow I'm expecting to follow is:
> 
>     1. Submit the obvious trivial patch for this upstream.
> 
>     2. Add that patch -- downloaded from one of the mailing lists -- to Nixpkgs as part of updating to 2.52.0.
> 
>     3. Upstream will probably have some discussion about whether to just take this patch or make some more fundamental change to this test, and once that eventually resolves, whatever solution they pick will probably stop our patch applying cleanly, indicating we can safely remove it.
> 
> 
> My aim is just to avoid having the local workaround be a local workaround that hangs around forever because either nobody gets around to reporting it upstream so it never gets fixed, or it does get fixed upstream but there's no indication that our workaround should be removed, as would be the case for just skipping the test.
> 
> (I expect there's a bunch of patches and skips and so forth in our current Git derivation definitions that are now redundant and/or should be reported upstream but nobody has ever done that. Fixing that issue is clearly a bigger project, but I don't want to make things worse in that regard.)

That works for me. I am preparing a patch to submit to the mailing list now and will reference it here once it has been submitted, and will also prepare a PR to update to 2.52.0 with a patch included. Thanks for the guidance -- I'm new to contributing to nixpkgs.

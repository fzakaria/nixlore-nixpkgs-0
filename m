From: "ethernet-gravy" <ethernet-gravy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: AMD RDNA3 fails to load driver, falls back to software renderer (swrast)
Date: Sat, 04 Jul 2026 13:36:03 +0000
Message-ID: <538006.c4882207560@nixpkgs.nixlore.dev>
In-Reply-To: <538006@nixpkgs.nixlore.dev>
References: <538006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538006#issuecomment-4882207560
X-GitHub-Login: ethernet-gravy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the answers so far:

> Have you rebooted? In particular, is the mesa version in /run/opengl-driver up to date as well as your packages? e.g. run

Yes, I did reboot quite a few times. This issue started happening with `ghostty`. I just gave up on `ghostty` and started using `foot`. I made this issue when it also started happening with lem.
output of the realpath command: `/nix/store/gqpsfqzgbcbwbh12n3sjxk2x4gqgy8lq-mesa-26.1.3/lib` so yes, the latest. 

> Are you sure that the OS and the tested packages are from the same-ish nixpkgs commit? Mixing very different versions often causes such complications with Mesa.
> It is very likely y'all have software installed from multiple channels, which makes things generally confusing.

there were a few packages from stable installed to my system. I have removed them just to check and the issue still persists.

> UPDATE: I had a totally different problem on my end so my report here isn't useful nor comes to this case. Please ignore.

What was the problem on your end?

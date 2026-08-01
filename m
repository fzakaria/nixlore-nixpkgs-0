From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: 0.21.1 -> 0.22.0
Date: Sat, 01 Aug 2026 15:13:38 +0000
Message-ID: <547295.c5152022161@nixpkgs.nixlore.dev>
In-Reply-To: <547295@nixpkgs.nixlore.dev>
References: <547295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547295#issuecomment-5152022161
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So looking at the official guidelines, im not sure if it is or not. https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases
> 
> It mentions breaking changes, but nothing about the software itself works differently now, its still just "start up and use" and all the functionalities are the same. The package itself doesnt work differently either, it still just is a program called "supersonic" when running it and all that has changed is the package name, which is an alias to the unified one now.
> 
> Feels like a grey area in a way. Unless someone with authority chimes in, i think we just open the backport PR with a label, make a comment about our uncertainties regarding this, and then someone with authority decides.

Not sure I'd call myself an authority but my take is that if you're possibly breaking someone's install and force them to make adjustments to their configuration when they update within a stable release you're breaking things in unacceptable ways.

If I'm on 26.05 I expect to run flake/channel update, rebuild and move on. If I have supersonic-wayland in my config suddenly I have to make changes. Maybe I'm chasing another bugfix and now you're throwing another thing in my way. I've seen people merge changes like that mid-release and it always annoys the hell out of me. We have a 6 month cycle. If someone is that impatient they can install individual package from unstable. 

I do appreciate the the work here though for master branch. Confirmed working fine without issues

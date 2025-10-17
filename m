From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: disable tests that fail on Darwin
Date: Fri, 17 Oct 2025 01:34:41 +0000
Message-ID: <452044.c3413457603@nixpkgs.nixlore.dev>
In-Reply-To: <452044@nixpkgs.nixlore.dev>
References: <452044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452044#issuecomment-3413457603
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was unable to reproduce it on my x86 box
> 
> For what it's worth, assuming we're talking about [this error](https://hydra.nixos.org/build/309175381/nixlog/1), I just had it happen on my x86_64-darwin machine. (Couldn't figure out why it was even trying to install `sbcl` at first - turns out it's a _very_ transitive dependency of `whisperx`.) Anything I can do to help track it down?

Oddly enough, that's good news. I'll do some poking around tomorrow to see if this has been reported by others. 

My suspicion is that the fix will be to upgrade.

From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaper-sws-extension: 2.14.0.3 -> 2.14.0.7
Date: Fri, 17 Oct 2025 20:52:54 +0000
Message-ID: <449183.c3417148838@nixpkgs.nixlore.dev>
In-Reply-To: <449183@nixpkgs.nixlore.dev>
References: <449183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449183#issuecomment-3417148838
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yzhou216 The Mac version is broken. We could use some help there as we don't have any Mac machines.
> 
> Quoting @pancaek's comment from the other pr:
> 
> > `dontUnpack=true;` stops the files from being moved to the right place, and I'd originally set dontUnpack because the dylib made the standard unpackPhase fail. We may need to patch the dylib with libraries futher but I can't test that without a darwin machine.
> > We might still want to leave it marked broken until someone on darwin can test it for me, not sure what the policy is for that.

I can try to debug it on my friend's Mac machine in the evening.  BTW, do you have `nixpkgs-review-gha` setup?

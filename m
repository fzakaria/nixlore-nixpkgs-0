From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graylog: tracking issue
Date: Wed, 18 Mar 2026 23:26:07 +0000
Message-ID: <499333.c4086263775@nixpkgs.nixlore.dev>
In-Reply-To: <499333@nixpkgs.nixlore.dev>
References: <499333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499333#issuecomment-4086263775
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 25.11: remove 6.0/6.1
> 
> As mentioned in [#499866](https://github.com/NixOS/nixpkgs/pull/499866), please split adding 6.3 and removing 6.0 and 6.1 into two separate PRs, as we cannot introduce these breaking changes in 25.11.
> 

agree! I will split the PR's.  but should I make one PR for removing both (6.0/6.1) or separate PR for both version? 

> > 26.05: should we also keep the 6.3?
> I vote against it. Let's keep nixpkgs clean

so we need another voice(s) ((-; I kept using the 6.3 until the 7.0.2 (or so). after one or two "fix" releases and testing in lab I moved all my production to 7.0.x.

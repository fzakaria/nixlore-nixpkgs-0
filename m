From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: remove K3s test exclusion from yamlfmt
Date: Sat, 13 Dec 2025 00:04:07 +0000
Message-ID: <469989.c3648557913@nixpkgs.nixlore.dev>
In-Reply-To: <469989@nixpkgs.nixlore.dev>
References: <469989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469989#issuecomment-3648557913
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > What was the reasoning behind removing the backport label here?
> 
> If the logic is that #465406 is not backported and therefore backporting _this_ PR will break treefmt on the release branches, then I think the correct thing to do is revert this change until it can be applied to all currently developed versions.

I think that was the reason, though I'm pretty sure there should be no issues with backporting #465406 as well since it only changed test internals. I'll create & test the PRs.

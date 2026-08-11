From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g3proxy: 1.12.3 -> 1.12.4
Date: Tue, 11 Aug 2026 16:26:16 +0000
Message-ID: <547818.c5255888858@nixpkgs.nixlore.dev>
In-Reply-To: <547818@nixpkgs.nixlore.dev>
References: <547818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547818#issuecomment-5255888858
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > It is recommended to switch to [vey-proxy 1.14](https://github.com/VEY-OSS/vey/releases/tag/vey-proxy-v1.14.0) as main authors of [G3 Project](https://github.com/bytedance/g3?rgh-link-date=2026-08-11T15%3A50%3A17Z) have moved to [VEY Project](https://github.com/VEY-OSS/vey?rgh-link-date=2026-08-11T15%3A50%3A17Z).
> > 
> > 
> > I'm planning to drop maintenance of g3proxy, are you interested into taking over this and fixing it?
> 
> Interested but don't know how to start.

Submit a PR to add yourself to a new package called veyproxy, copy the g3proxy module and the package and add yourself as a maintainer. Tag me as a reviewer and I can merge your initial PRs until you can use the merge-bot easily.

Then, we can deprecate g3proxy or keep it, depends on what you think is the best.

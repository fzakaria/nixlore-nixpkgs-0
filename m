From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bencher, bencher-console: init at 0.5.8
Date: Sat, 03 Jan 2026 19:03:54 +0000
Message-ID: <456672.c3707282491@nixpkgs.nixlore.dev>
In-Reply-To: <456672@nixpkgs.nixlore.dev>
References: <456672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456672#issuecomment-3707282491
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@epompeii I haven't found the time to get the server parts to run properly.

I wouldn't be opposed to land a version containing just the CLI, without the server and frontend parts initially.

That should be sufficient to push to the hosted platform, or self-hosted versions of it using the containers you publish.

However, considering I don't know yet if I'll end up using `bencher` or not, the package shouldn't exclusively maintained by me.

Would you be up to also [maintain the package in nixpkgs](https://github.com/NixOS/nixpkgs/tree/master/maintainers#definition-and-role-of-the-maintainer)?

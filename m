From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Fri, 27 Mar 2026 18:12:31 +0000
Message-ID: <488117.c4144383459@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4144383459
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My concern with this PR is not that it is not useful, I can see it being useful for some people.

However, most updates done to this package right now is very simple. I run the github flake version on my server so I get all the latest changes as soon as the master branch is updated. So whenever I get requested for a review I pretty much just run it and test it and it's good to go. I know they are working as I'm already running a version that is ahead of that every day.

With this, it's extra code surface that could bring problem, but more importantly I as a maintainer cannot test even if I wanted to. That put myself in a hard position, if I approve this it could mean that I could not longer maintain and test it in the way I currently can.

The reason I suggest llama swap or otherwise a similar mechanism is that if I can run models dynamically and I know it can work on 1 port with 1 service, I can also test it with another port with the same GPU. It's not ideal, and I cannot test it as much in depth as I can currently, but it's better than a static config that I have no control over.

I hope you can understand my perspective, it's great that people like yourself are willing put in their own time into Nix like myself. But I'm just worried about long term maintenance.

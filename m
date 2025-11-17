From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfa: 2.64.2 -> 2.65.0
Date: Mon, 17 Nov 2025 19:36:21 +0000
Message-ID: <462629.c3543547297@nixpkgs.nixlore.dev>
In-Reply-To: <462629@nixpkgs.nixlore.dev>
References: <462629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462629#issuecomment-3543547297
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok wait I will try to explain it again.

The other PR is there to introduce the update so it builds for unstable, while this PR is there to update pyfa in general. I want to keep them separated so the automatic backport just works without any manual steps. 
Otherwise if we merged this PR with both commits, it would probably break the build in stable, so I want to wait for the other PR to be merged first, thus then removing the identical commit from this PR and hopefully allowing the automatic backport,

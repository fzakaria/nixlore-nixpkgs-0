From: "collinfunk" <collinfunk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.9 -> 9.10
Date: Sat, 07 Feb 2026 03:49:03 +0000
Message-ID: <487081.c3863503686@nixpkgs.nixlore.dev>
In-Reply-To: <487081@nixpkgs.nixlore.dev>
References: <487081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3863503686
X-GitHub-Login: collinfunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, Collin! We use the GNU mirrors, so I suspect that whichever mirror I was sent to hadn't been updated with the new version yet. All good now.
> 
> I've also picked up your patch for https://bugs.gnu.org/80339.

Great, thanks!

By the way, it is interesting that you use `--enable-install-program=kill,uptime`. We disabled them by default because most other distributions use the versions from util-linux and procps. I'll keep that in mind, so we hopefully don't miss a bug like those missing documentation anchors. :)

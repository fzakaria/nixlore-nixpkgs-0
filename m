From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: set target framework to net10.0
Date: Wed, 19 Aug 2026 00:39:14 +0000
Message-ID: <554019.c5336044516@nixpkgs.nixlore.dev>
In-Reply-To: <554019@nixpkgs.nixlore.dev>
References: <554019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554019#issuecomment-5336044516
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that this change is simpler, what do you think?

If there are no negative consequences to targeting net10, then that's great.  It removes a lot more dependencies.

Since it uses `selfContainedBuild = true`, I believe it would have previously been running on net8 runtime, rather than the one specified in `dotnet-runtime`.  Now it'll be running on net10.

I would recommend doing some testing, especially since there's no `passthru.tests`.

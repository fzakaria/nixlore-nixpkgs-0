From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] dart / flutter: enable strictDeps, enable structuredAttrs, modernize packages
Date: Mon, 30 Nov 2026 17:38:53 +0000
Message-ID: <562933.c7286634117@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933#issuecomment-7286634117
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased to resolve the merge conflicts again and I've taken a look at current Hydra builds of affected packages to see if there are any files that get their shebangs patched that we should be worried about, but I don't see anything.

So I think this is as good as it's going to get; it's blocking things like https://github.com/NixOS/nixpkgs/pull/589765 and interested parties have had plenty of time to comment on this. I'm going to go ahead and merge this.

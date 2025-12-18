From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.11] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Thu, 18 Dec 2025 15:03:26 +0000
Message-ID: <472017.c3670750285@nixpkgs.nixlore.dev>
In-Reply-To: <472017@nixpkgs.nixlore.dev>
References: <472017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472017#issuecomment-3670750285
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The treewides and package fixes will not be backported here.
> 
> What's the reason for skipping treewides? I think that would make backporting individual packages harder. If the emphasis is on _here_, do you plan to do that in a follow up PR?

I *think* treewides are generally not backported. I don't know if there is any actual guideline in this regard though.

From: "preprocessor" <preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Sat, 22 Aug 2026 22:21:47 +0000
Message-ID: <550580.c5382905530@nixpkgs.nixlore.dev>
In-Reply-To: <550580@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#issuecomment-5382905530
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect it'd be smarter to
> 
> * only expose an attrSet of attrSets, where the outer keys are `name`s, and internal keys are `body` and `modifiers`, nothing else really
>   
>   * as it is right now, I'm concerned with the "maintenance burden of keeping the nix code in sync with upstream" cost vs the benefits gained of this templating

I agree, and have simplified the options for each modifier into a single modifier option that is just a string.

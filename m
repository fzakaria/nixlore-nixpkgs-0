From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Automatically notify/request review of maintainers for dependents affected by the addition of knownVulnerabilities
Date: Fri, 29 Aug 2025 20:13:34 +0000
Message-ID: <438368.c3238151970@nixpkgs.nixlore.dev>
In-Reply-To: <438368@nixpkgs.nixlore.dev>
References: <438368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438368#issuecomment-3238151970
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a way that's similar to getting notified about build failures... which we have no good solution for either.

Although this should technically be discoverable. I think it would show up as a package removal, because the insecure package would disappear from the Eval results.

I wonder whether we should just ping maintainers of *removed* packages in general - no matter whether the files for these packages were changed or not.

cc @NixOS/nixpkgs-ci

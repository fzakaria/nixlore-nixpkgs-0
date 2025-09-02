From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: update acceptable rebuild count
Date: Tue, 02 Sep 2025 21:01:04 +0000
Message-ID: <439708.rc2317165301@nixpkgs.nixlore.dev>
In-Reply-To: <439708.rc2317093358@nixpkgs.nixlore.dev>
References: <439708@nixpkgs.nixlore.dev> <439708.rc2317093358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439708#discussion_r2317165301
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -492,7 +492,7 @@ In addition, major package version updates with breaking changes are also accept
>  
>  Which changes cause mass rebuilds is not formally defined.
>  In order to help the decision, CI automatically assigns [`rebuild` labels](https://github.com/NixOS/nixpkgs/labels?q=rebuild) to pull requests based on the number of packages they cause rebuilds for.
> -As a rule of thumb, if the number of rebuilds is **over 500**, it can be considered a mass rebuild.
> +As a rule of thumb, if the number of rebuilds is **1000 or more**, the pull request meets the definition of causing a mass rebuild.

For me it's important to give a bit of an idea *when* it might be OK to have between 500 and 1000 - and what to do when you're not sure. For too many contributors this *is* a hard rule, it took me a half a year or so of repeatedly asking before I *started* to understand that this 500 rule is not set in stone...

Of course, if that is what is required to develop into someone "who knows what they're doing".. then so be it :D

(I always miss the potential `@NixOS/staging` team ping in that case. I still don't have a good idea of who is able to make that decision at any time and ping people seemingly randomly)

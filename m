From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: update acceptable rebuild count
Date: Tue, 02 Sep 2025 20:33:47 +0000
Message-ID: <439708.rc2317099814@nixpkgs.nixlore.dev>
In-Reply-To: <439708.rc2317093358@nixpkgs.nixlore.dev>
References: <439708@nixpkgs.nixlore.dev> <439708.rc2317093358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439708#discussion_r2317099814
X-GitHub-Login: emilazy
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

Yes, I believe that this change will lead to worse decisions on average. There is a difference between a rule of thumb and a limit-unless-you-are-sure-you-know-what-you-are-doing.

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Automatically notify/request review of maintainers for dependents affected by the addition of knownVulnerabilities
Date: Sat, 30 Aug 2025 15:40:53 +0000
Message-ID: <438368.c3239354081@nixpkgs.nixlore.dev>
In-Reply-To: <438368@nixpkgs.nixlore.dev>
References: <438368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438368#issuecomment-3239354081
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect they may care about dependencies of their package being broken, dropped or insecure... Even if there is nothing they can do about it, besides voice their concerns or objections on the PR causing the regression.
> 
> If the failure is channel blocking, they can be re-assured that a solution will come quickly. If the failure is _not_ channel blocking, I can see how the average leaf-package maintainer would be rightfully concerned about their package breaking due to dependency issues.
>
> The increased attention may also help to highlight premature `drop` PRs that should not be merged.

Note that most of these regressions in practice are caused by build rather than eval issues, so achieving this kind of goal requires a more comprehensive solution. I am also not convinced that the notification noise would really help rather than hinder in many of those cases. But I do think that the standard “foo: drop” case should automatically ping the maintainer of that package and I do think that some kind of notification at some point in the process makes sense for things like Qt 5 WebEngine.

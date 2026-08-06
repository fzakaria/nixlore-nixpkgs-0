From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: process for dropping package that is a frequently-used dependency
Date: Thu, 06 Aug 2026 08:04:13 +0000
Message-ID: <548704.c5202030769@nixpkgs.nixlore.dev>
In-Reply-To: <548704@nixpkgs.nixlore.dev>
References: <548704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548704#issuecomment-5202030769
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although adding to that: I think if a package can not be easily re-init we should just deprecate (`warnAlias`, `lib.warnOnInstantiate` etc.) it like we already usually do before dropping potentially commonly used packages. That way people get friction but can still use it (and/or complain)

I think that would be a very good solution for almost all package removals that are not security relevant, to just mark packages as deprecated and then have them be auto-deleted in like 1 month.
Packages like themes may naturally not have very active maintainers because there probably is not much happening on the repos, although may still have quite some users.

I think it would mainly reduce fraction for normal users and incentives being active for the package you are using yourself too. Because right now after updating my system I may discover that e.g. my package/theme was removed and i have to revert the update to continue using my theme and am not able to update my system without finding another theme I want to use/remove the theme for now.

If there would be a deprecation warning before at least, something like a re-instatement pr etc. wouldnt be necessary and I could continue to normally using my theme, see there is a deprecation warning, and then see if there is anything I can fix to have it not be deprecated if I want to continue using it/see if anyone else has done something and have it resolved before the deprecation timer. So as not to wait a couple of update cycles etc. until the re-instatement is done and I can normally use my system again.

Ofc unstable can just break things, but if its not necessary to break stuff right now, maybe there could be a policy and automation that reduces this a little bit?

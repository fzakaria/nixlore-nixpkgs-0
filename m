From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] inventree: drop
Date: Mon, 23 Mar 2026 06:35:06 +0000
Message-ID: <500291.c4108350406@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291#issuecomment-4108350406
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Thanks for your thorough review and your efforts towards getting the new PRs merged.

I have to point out that it appears to me that there is way too much insider knowledge required in order to do things right and this leads to a lot of inefficiencies, both on the contributors side as well as reviewers side.

If packages using python version xy should be rejected, why is there no CI check for this?
If `with lib;` should not be used, why isn't there a check?
Same for many other things you pointed out.

This situation does not seem to make sense. I imagine hours if not days of accumulated maintainers time being wasted on commenting on these things. How long would it take to implement a check for this? A couple of hours at worst?

If human attention is our bottleneck, which it seems to be, given that this PR was not reviewed by maintainers of appropriate knowledge for weeks, then implementing these checks should really be made a priority.

From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_8, pnpm_9: mark insecure
Date: Sat, 27 Jun 2026 10:12:49 +0000
Message-ID: <535905.r4584924923@nixpkgs.nixlore.dev>
In-Reply-To: <535905@nixpkgs.nixlore.dev>
References: <535905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535905#pullrequestreview-4584924923
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I think that's an acceptable thing to do for packages that are actually still maintained.

That sounds reasonable.

When backporting this, how should we decide which packages are maintained and remove `meta.knownVulnerabilities` from them?
We could purely judge it whether people have made any comments or references about the package in the EOL issues.
But what I'd prefer for fewer stable breakages is delaying the backport for a few days or weeks, so people who actively use those package have time to submit patches.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>

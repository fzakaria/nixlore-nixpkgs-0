From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obscura: fix --version reporting 0.1.0 instead of the packaged release
Date: Sun, 02 Aug 2026 18:04:19 +0000
Message-ID: <547852.r4839383753@nixpkgs.nixlore.dev>
In-Reply-To: <547852@nixpkgs.nixlore.dev>
References: <547852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547852#pullrequestreview-4839383753
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm that the fix works.

I suggest to optionally add `versionCheckHook` to have an in-build verification of the version being correctly reported.

(I'm sadly only a package maintainer myself, but I think you can use the merge bot for merging your PR, see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-merge-pull-requests-yourself)

Reviewed-by: Zocker1999NET <Zocker1999NET@users.noreply.github.com>

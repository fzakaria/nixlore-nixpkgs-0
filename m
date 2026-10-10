From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.libcxx: 21.1.6+apple-sdk-26.5 -> 22.1.6+apple-sdk-27.0
Date: Sat, 10 Oct 2026 10:02:50 +0000
Message-ID: <567433.r5478555127@nixpkgs.nixlore.dev>
In-Reply-To: <567433@nixpkgs.nixlore.dev>
References: <567433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567433#pullrequestreview-5478555127
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes LGTM. I don't have enough experience to merge this though.

in-tree patch is functionally identical to https://github.com/llvm/llvm-project/commit/a558d656043734cc4d02e0a0a12e4c308c28f8c7.diff

Requesting review from @NixOS/llvm again to get some eyes on this before the feature freeze in two weeks.

For the release:

IMO the changes to LLVM are non-breaking so we can set the dead line for this to the regular feature freeze are libcxx changes might be breaking.

Reviewed-by: Scrumplex <Scrumplex@users.noreply.github.com>

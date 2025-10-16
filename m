From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] haskellPackages: stackage LTS 24.12 -> LTS 24.16
Date: Thu, 16 Oct 2025 19:56:57 +0000
Message-ID: <452254.c3412630209@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254#issuecomment-3412630209
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was enabled for all staging-esque branches, because it's the only way to make sure that things you merge are *actually* correct, when merged (linting, formatting, eval, etc.). A PR-based check can always introduce regressions when merging multiple PRs with interactions.

For now, we can still push simple fixes directly. This will not change anytime soon. For that to change, we'd first need to implement all periodic merges as PR, as discussed in https://github.com/NixOS/nixpkgs/issues/424345.

(Edit: And changing this would also require figuring out a replacement for the merge-base/staging stuff, because that requires the ability to push directly into staging as well...)

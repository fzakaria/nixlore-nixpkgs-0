From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpmBuildHook: Fix pnpmFlags location, clarify argument segmentation
Date: Sat, 24 Oct 2026 00:42:39 +0000
Message-ID: <550875.r5635881784@nixpkgs.nixlore.dev>
In-Reply-To: <550875@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875#pullrequestreview-5635881784
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `svelte-check` builds on `x86_64-linux`
- Verified that pnpm accepts `pnpmFlags` as expected for pnpm 10 through 12
- Verified that there are no in-tree usages of `pnpmFlags` in nixpkgs on `master` at the time of writing, so the flag location change shouldn't affect anything there

Reviewed-by: thunze <thunze@users.noreply.github.com>

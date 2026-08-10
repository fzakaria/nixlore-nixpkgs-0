From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpmBuildHook: Fix pnpmFlags location, clarify argument segmentation
Date: Mon, 10 Aug 2026 18:46:50 +0000
Message-ID: <550875.r4899823015@nixpkgs.nixlore.dev>
In-Reply-To: <550875@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875#pullrequestreview-4899823015
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this!

- I'm not exactly a bash expert, but I read up on most of the syntax and the bash diff LGTM so far
- Verified that `pnpmFlags` now works as expected
- Verified that the pnpm build logs for `svelte-check` are now readable
- Verified that `filebrowser` and `svelte-check` build on `x86_64-linux`
- Re `filebrowser` on darwin: Maybe `__darwinAllowLocalNetworking` could help here? Not really relevant to this PR though.

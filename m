From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Wed, 10 Dec 2025 23:21:33 +0000
Message-ID: <469437.c3639348948@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#issuecomment-3639348948
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I like to core idea of making it similar to other ecosystems (excluding `gradle.fetchDeps`).

However changing the pnpm version is uglier in both cases that you were thinking about, and unfortunately most packages are not on the latest version. This could be simpler with [buildPnpmPackage](https://github.com/NixOS/nixpkgs/issues/317927), but I'm not sure if we would want that.

I'll read the details of this PR and the linked issue in a few days.

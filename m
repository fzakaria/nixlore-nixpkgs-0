From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-next-26.05] tinysparql: include upstream patch for sqlite float-related test fixes
Date: Sun, 18 Oct 2026 08:03:57 +0000
Message-ID: <575520.r5562041601@nixpkgs.nixlore.dev>
In-Reply-To: <575520@nixpkgs.nixlore.dev>
References: <575520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575520#pullrequestreview-5562041601
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Verified that this fixes the build of `tinysparql` on `x86_64-linux`
- Verified that `tinysparql.passthru.tests` pass on `x86_64-linux`
- Haven't tested on `aarch64-linux` because its dependencies are not cached yet (at all), but I don't expect this patch to cause problems on that platform specifically

Reviewed-by: thunze <thunze@users.noreply.github.com>

From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] doctest: 2.5.0 -> 2.5.2
Date: Sun, 24 May 2026 18:51:03 +0000
Message-ID: <523568.r4353264519@nixpkgs.nixlore.dev>
In-Reply-To: <523568@nixpkgs.nixlore.dev>
References: <523568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523568#pullrequestreview-4353264519
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Change is acceptable for the release
- Verified that both `doctest` and `wf-config` build on `x86_64-linux`
  - In fact, this update fixes the build of `wf-config` via https://github.com/doctest/doctest/pull/1100

Reviewed-by: thunze <thunze@users.noreply.github.com>

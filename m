From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctest: 2.5.0 -> 2.5.2
Date: Fri, 22 May 2026 20:15:24 +0000
Message-ID: <514727.r4348604474@nixpkgs.nixlore.dev>
In-Reply-To: <514727@nixpkgs.nixlore.dev>
References: <514727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514727#pullrequestreview-4348604474
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that both `doctest` and `wf-config` build on `x86_64-linux`
  - In fact, this update fixes the build of `wf-config` via https://github.com/doctest/doctest/pull/1100
- Verified that `meta.changelog` evaluates to a valid changelog URL

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>

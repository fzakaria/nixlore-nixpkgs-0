From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysprof: enable strictDeps, enable structuredAttrs
Date: Mon, 24 Aug 2026 20:32:34 +0000
Message-ID: <553660.r5012283724@nixpkgs.nixlore.dev>
In-Reply-To: <553660@nixpkgs.nixlore.dev>
References: <553660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553660#pullrequestreview-5012283724
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (512b760850724f120e0ab354d3b4b33e2f26d507 at the time of writing) on `x86_64-linux`:
  - Verified that `sysprof` builds
  - Verified that both `gnome-builder` and `mutter` build (both are revdeps of `sysprof`)
  - Verified basic functionality of `sysprof` on a fresh GNOME install
- Consider retargeting to `master` as the rebuild count is rather low.

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>

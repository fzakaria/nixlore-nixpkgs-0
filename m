From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: fix errors building with Clang 23
Date: Fri, 27 Nov 2026 00:35:38 +0000
Message-ID: <593134.r6081997683@nixpkgs.nixlore.dev>
In-Reply-To: <593134@nixpkgs.nixlore.dev>
References: <593134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593134#pullrequestreview-6081997683
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! I haven't attempted another clang 23 build, but your build log looks fine and I've corroborated the changes with the clang 22 and 23 release notes. Also, thanks for sending the fix upstream!

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (cf0cf5469f49c121b8121c0e3c12ca751b777dd8 at the time of writing):
  - Verified that `pango` and `pango.tests` build on all 3 major platforms 
  - Verified basic functionality of all binaries in `$bin/bin` on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>

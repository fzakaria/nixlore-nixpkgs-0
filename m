From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json_c: apply memoryleak patch
Date: Wed, 11 Nov 2026 10:34:04 +0000
Message-ID: <586077.r5857370553@nixpkgs.nixlore.dev>
In-Reply-To: <586077@nixpkgs.nixlore.dev>
References: <586077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586077#pullrequestreview-5857370553
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (a7fae8fcf6bea6522a134301af3dbc306b903797 at the time of writing):
  - Verified via `NIX_DEBUG` that `-DNDEBUG` is passed to `gcc` when building `json_object.c` (on `x86_64-linux`)
  - Verified that `json_c` builds on all 3 major platforms
  - Verified that the reverse dependencies `bind`, `elfutils`, and `gdal` build on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>

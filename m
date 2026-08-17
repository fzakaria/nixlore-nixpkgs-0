From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: enable structuredAttrs
Date: Mon, 17 Aug 2026 21:07:40 +0000
Message-ID: <553659.r4954576507@nixpkgs.nixlore.dev>
In-Reply-To: <553659@nixpkgs.nixlore.dev>
References: <553659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553659#pullrequestreview-4954576507
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (3365511f023d35bdc8b913a5642b4b8f4d681c90 at the time of writing) on `x86_64-linux`:
  - Verified that `glib` builds
  - Verified that build output differences for all outputs of the package before vs. after this change look harmless
  - Verified basic functionality of the binaries `gapplication`, `gio`, and `gsettings`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>

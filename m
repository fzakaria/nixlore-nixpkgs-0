From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sv-lang_10: fix build against fmt 12
Date: Wed, 12 Aug 2026 16:24:01 +0000
Message-ID: <551902.c5269498493@nixpkgs.nixlore.dev>
In-Reply-To: <551902@nixpkgs.nixlore.dev>
References: <551902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551902#issuecomment-5269498493
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage re: "can this be submitted upstream?" — checked, and there isn't really a natural upstream target for it: slang doesn't maintain release branches for old versions, and 10.0 is already superseded by 11.0+ (which carries the real fix, commit 5a898b4b9). This fix only exists because nixpkgs' \`sv-lang_10\` deliberately pins the older 10.0 release specifically for circt's \`firtool-1.147.0\` compatibility, so it's inherently a downstream/packaging-side backport rather than something upstream slang would want on their own tree.

Pushed the postPatch restructuring per your nit.

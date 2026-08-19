From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] censor: 0.10.0 -> 0.10.1
Date: Wed, 19 Aug 2026 20:15:30 +0000
Message-ID: <554308.r4976360658@nixpkgs.nixlore.dev>
In-Reply-To: <554308@nixpkgs.nixlore.dev>
References: <554308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554308#pullrequestreview-4976360658
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that the package builds on `x86_64-linux`
- Verified basic functionality of the package on `x86_64-linux`
- Note: The new feature "Partially redact images with previously unsupported colorspaces (upstream feature)" (https://codeberg.org/censor/Censor/commit/85a24ee5e5af9422a822604858bf1dc3d0e82ce4) seems to require pymupdf 1.28.2 (we're currently on 1.27.2.3), but since this is an upstream (pymupdf) change only and didn't require touching censor (see the commit), that shouldn't be a blocker for updating censor.

Reviewed-by: thunze <thunze@users.noreply.github.com>

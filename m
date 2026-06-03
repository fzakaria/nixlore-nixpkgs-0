From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Wed, 03 Jun 2026 21:20:01 +0000
Message-ID: <511524.c4616809628@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4616809628
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for rebasing @nadja-y !

Did you forget to add `leangz` to `buildInputs` in in https://github.com/NixOS/nixpkgs/pull/511524/changes/38d70532a40eff2412fa1caf74173b7475f94c15 ? I agree disabling `INSTALL_LEANTAR` and providing `leantar` (leangz) through `buildInputs` at runtime is better than what I had.

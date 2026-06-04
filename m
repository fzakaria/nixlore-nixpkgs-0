From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Thu, 04 Jun 2026 19:33:36 +0000
Message-ID: <511524.c4625462536@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4625462536
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I guess the tradeoff is ultimately between whether to save space when gc is not run at the expense of more compression. For the deduplication of multiple versions, I think you can still aggressively gc and maintain your gc roots in your repo's so the "real" derivations on your storage are clean and optimizable.

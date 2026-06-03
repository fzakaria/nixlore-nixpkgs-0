From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Wed, 03 Jun 2026 19:01:51 +0000
Message-ID: <511524.c4615799726@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4615799726
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure leantar would necessarily be better here — we already deviate from the Lake cache system by design, and leantar archives are unpacked upon distribution anyway. If leantar achieves a substantially better compression ratio it might be worth reimplementing the unpacking, but otherwise xz is what Hydra uses natively.

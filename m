From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.26.2 -> 0.26.5
Date: Sat, 05 Sep 2026 15:46:23 +0000
Message-ID: <540252.r5121889150@nixpkgs.nixlore.dev>
In-Reply-To: <540252@nixpkgs.nixlore.dev>
References: <540252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540252#pullrequestreview-5121889150
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

generally seems fine. haven't tested dependents, but p11-kit itself builds on x86_64-linux and the diff seems low-risk. i don't see any effectual api changes and such that seem likely to cause breakage.

also fixes CVE-2026-13757 and CVE-2026-18938. neither are particularly high severity, just DoS bugs, but still seem like fixes worth taking.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>

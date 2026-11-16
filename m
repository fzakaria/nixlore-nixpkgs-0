From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: remove unneeded packages from the bootstrap
Date: Mon, 16 Nov 2026 00:17:02 +0000
Message-ID: <582947.r5913704223@nixpkgs.nixlore.dev>
In-Reply-To: <582947@nixpkgs.nixlore.dev>
References: <582947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582947#pullrequestreview-5913704223
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

we're far from an expert on darwin stdenv, but we've been staring it recently for other reasons, and looking at this and all the relevant derivations, it seems quite reasonable. haven't bootstrapped the entirety of stdenv ourselves, only the first few stages, but so far it seems fine. imo if you've tested that this bootstraps fine, this is good to go.

(honestly, im not sure who *is* qualified to review this in deep detail other than you or emily, but i think that given the way stdenv is set up and that none of these dependencies make it to the final stage, this should be fine so long as it builds.)

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>

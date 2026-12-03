From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.3.2 -> 1.4.0
Date: Thu, 03 Dec 2026 16:55:37 +0000
Message-ID: <596128.r6174400037@nixpkgs.nixlore.dev>
In-Reply-To: <596128@nixpkgs.nixlore.dev>
References: <596128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596128#pullrequestreview-6174400037
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Filippo (Age creator) has [hastily written a bit more about the situation](https://words.filippo.io/nsa-advisory/) that prompted him to release this new version and deprecate all classical encryption support immediately. It is based on a [NSA advisory from a few days ago](https://media.defense.gov/2026/Dec/01/2004039413/-1/-1/0/CSA_Immediate_Actions_Push_Toward_PQC.PDF) recommending an "immediate transition to post-quantum cryptography". The NSA hasn't come out and explicitly said it, but Filippo's summary reading between the lines is that "256-bit elliptic curves (P-256 and Curve25519/X25519/Ed25519) are likely broken or significantly weaker than we thought". With that in mind, I think it's acceptable to merge and backport this, even if some packages break in the meanwhile, and some Age users in stable get caught by the breaking changes.

Reviewed-by: Sighery <Sighery@users.noreply.github.com>

From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Tue, 02 Jun 2026 17:21:59 +0000
Message-ID: <511524.c4605070495@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4605070495
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking back at this PR I notice that the cadical changes I took from here were incomplete and forgot to include `-DINSTALL_CADICAL=OFF` etc. and https://github.com/NixOS/nixpkgs/pull/526718 was clearly not the right place to make that change, sorry about that!

I would like to help (to the best of my ability) to get this PR merged. If I understood [SuperSandro's comment](https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3137725277) correctly, we should move the "artifact pre-densification" (a.k.a. mathlib compression) to its own PR.

Sorry again for causing a mess!

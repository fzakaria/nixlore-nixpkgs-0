From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kbd: 2.8.0-unstable-2025-08-12 -> 2.9.0
Date: Wed, 17 Sep 2025 22:24:04 +0000
Message-ID: <443881.r3236455942@nixpkgs.nixlore.dev>
In-Reply-To: <443881@nixpkgs.nixlore.dev>
References: <443881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443881#pullrequestreview-3236455942
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

didn't look at `kbd` at all, but the `audit` change looks reasonable. I can't reproduce the failure, and thus i can't verify this fix works either, but i will accept your own diligence there. If i do get a log somewhere, i'll see whether there is a better fix than just not doing parallel checks, but until then this is okay.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>

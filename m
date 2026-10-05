From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: patch for flaky test
Date: Mon, 05 Oct 2026 23:41:28 +0000
Message-ID: <570666.r5422020330@nixpkgs.nixlore.dev>
In-Reply-To: <570666@nixpkgs.nixlore.dev>
References: <570666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570666#pullrequestreview-5422020330
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

i can reproduce the failure before, and the fix looks reasonable in principle, the patch looks fine, and `navidrome` builds on {x86_64,aarch64}-linux.

this approval should, in theory, let you use the merge bot once you've tested (potentially by whoever was experiencing the flakiness, or whenever you're confident).

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>

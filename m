From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix Scudo allocator due to LLVM update
Date: Sat, 20 Sep 2025 14:29:05 +0000
Message-ID: <444605.r3249058240@nixpkgs.nixlore.dev>
In-Reply-To: <444605@nixpkgs.nixlore.dev>
References: <444605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444605#pullrequestreview-3249058240
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you! Sorry for not checking more thoroughly on the unpin. It was pinned to a specific version to stop it using the `_latest` alias so I figured the default LLVM version would be fine, but didn't check for upstream churn.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>

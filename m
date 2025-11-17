From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "curl: enable c-ares"
Date: Mon, 17 Nov 2025 21:26:24 +0000
Message-ID: <462692.r3474618318@nixpkgs.nixlore.dev>
In-Reply-To: <462692@nixpkgs.nixlore.dev>
References: <462692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462692#pullrequestreview-3474618318
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good as a quick and relatively safe fix for 25.11.

I don't have any particular opinion on whether `curlFull` should support c-ares in a future release, or if that support should be a separate package, but if we decide to add c-ares support in `curlFull`, that clearly needs a bit more thought than we can manage in time for 25.11 while avoiding regressions.

Reviewed-by: me-and <me-and@users.noreply.github.com>

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: make escrow optional, disable by default
Date: Sun, 06 Dec 2026 12:08:00 +0000
Message-ID: <597991.r6210543027@nixpkgs.nixlore.dev>
In-Reply-To: <597991@nixpkgs.nixlore.dev>
References: <597991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597991#pullrequestreview-6210543027
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Is there some gotcha towards rebuilding udisks2 with an overridden libblockdev when needed? udisks2 has <500 rebuilds - less than I thought - so this might be an option we could recommend as well if this breaks peoples' setups.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>

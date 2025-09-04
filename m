From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Swap: Ensure directory existence before creating swapfile with dd
Date: Thu, 04 Sep 2025 06:02:37 +0000
Message-ID: <439965.r3183564880@nixpkgs.nixlore.dev>
In-Reply-To: <439965@nixpkgs.nixlore.dev>
References: <439965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439965#pullrequestreview-3183564880
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good in theory

But i wonder (and this is more of a comment to the others) if we can simply replace this entire script with and `x-systemd.mkswap` flag in fstab??

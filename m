From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Wed, 30 Sep 2026 13:57:38 +0000
Message-ID: <566223.c5912770492@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5912770492
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, nice idea, it's basically the same thing I did manually with a unique name. But the derivation has two URLs, and only the first one that works (GitHub) is fetched. NVIDIA's archive is only checked when the GitHub download fails (e.g. with a 404). So to check both you need one variant per URL, with `urls` overridden to a single element, as I did in my review.

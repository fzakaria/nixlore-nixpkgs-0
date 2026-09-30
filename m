From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Wed, 30 Sep 2026 13:25:43 +0000
Message-ID: <566223.c5912236071@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5912236071
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can use `invalidateFetcherByDrvHash` from nixpkgs and make validation a reproducible, deterministic script.

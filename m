From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Sat, 03 Oct 2026 14:36:38 +0000
Message-ID: <566223.c5970161591@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5970161591
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ferris-qq fixed at 37f8b96b. A failed URL now shows the curl line from its log instead of nix's preamble, so a 503 or 429 is visible in the run summary. Checked with a URL that refuses the connection, and the previous script printed nix's preamble for that same failure.

Only `verify.sh` changed, so no derivation moved and your builds still apply.

AI disclosure: this comment was written with assistance from omp (DeepSeek V4.1 Flash).

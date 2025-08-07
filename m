From: "aln730" <aln730@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi-rbw: rofi-rbw miss dependency on Typer python library.
Date: Thu, 07 Aug 2025 21:06:23 +0000
Message-ID: <431670.c3165702485@nixpkgs.nixlore.dev>
In-Reply-To: <431670@nixpkgs.nixlore.dev>
References: <431670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431670#issuecomment-3165702485
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just add a typing backend like xdotool or wtype to your home.packages, and set the ROFI_RBW_TYPER variable to match, that should fix the crash

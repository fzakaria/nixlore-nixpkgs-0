From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot.tmp: also clean /var/tmp on boot when cleanOnBoot is set
Date: Mon, 29 Jun 2026 11:30:26 +0000
Message-ID: <523600.c4831961911@nixpkgs.nixlore.dev>
In-Reply-To: <523600@nixpkgs.nixlore.dev>
References: <523600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523600#issuecomment-4831961911
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, wait, this doesn't make sense.

As per the FHS, `/var/tmp` is supposed to be preserved between reboots: https://specifications.freedesktop.org/fhs/latest/varTmp.html

So I think it's deliberate that we only clear `/tmp`.

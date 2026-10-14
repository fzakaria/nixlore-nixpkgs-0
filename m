From: "psmedianator" <psmedianator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libcec: fix pythonSupport
Date: Wed, 14 Oct 2026 04:23:56 +0000
Message-ID: <573303.c6160848596@nixpkgs.nixlore.dev>
In-Reply-To: <573303@nixpkgs.nixlore.dev>
References: <573303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573303#issuecomment-6160848596
X-GitHub-Login: psmedianator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did test again, now `hdmi_cec` integration is working correctly. `pycec` contains `python` output from `libcec` under `$out/nix-support/propagated-build-inputs`. Looks like it's fixed, thanks!

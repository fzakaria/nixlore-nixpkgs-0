From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: fix for apktool v3
Date: Mon, 15 Jun 2026 23:06:44 +0000
Message-ID: <531881.c4713198401@nixpkgs.nixlore.dev>
In-Reply-To: <531881@nixpkgs.nixlore.dev>
References: <531881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531881#issuecomment-4713198401
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for upstreaming this, now I think it would be better to fetchpatch your fix as it'll apply more reliably and will give a nice revert message next time we bump and it's time to drop it https://salsa.debian.org/reproducible-builds/diffoscope/-/commit/02c65572b23b12713614b58d3e654294f7782945

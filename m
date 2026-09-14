From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: `AttributeError: module 'urllib.request' has no attribute 'URLopener'`
Date: Mon, 14 Sep 2026 17:35:12 +0000
Message-ID: <563273.c5668077574@nixpkgs.nixlore.dev>
In-Reply-To: <563273@nixpkgs.nixlore.dev>
References: <563273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563273#issuecomment-5668077574
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Debian and Ubuntu applied this patch: https://launchpadlibrarian.net/800485629/hplip-no-urlopener.patch but I don't know what the general policy is in NixOS.

Please open a PR applying the same patch using `fetchpatch`.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: 0.13.10 -> 0.20.0
Date: Tue, 28 Oct 2025 18:58:22 +0000
Message-ID: <455630.c3458041557@nixpkgs.nixlore.dev>
In-Reply-To: <455630@nixpkgs.nixlore.dev>
References: <455630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455630#issuecomment-3458041557
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electrum needs `trezor.optional-dependencies.hidapi`: https://github.com/spesmilo/electrum/blob/4.6.0/contrib/requirements/requirements-hw.txt#L4
And it cannot deal with the `.dev0` suffix.

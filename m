From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: fix hash
Date: Tue, 16 Dec 2025 12:39:53 +0000
Message-ID: <471200.c3660338236@nixpkgs.nixlore.dev>
In-Reply-To: <471200@nixpkgs.nixlore.dev>
References: <471200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471200#issuecomment-3660338236
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely there is still hash mismatch:

    error: hash mismatch in fixed-output derivation '/nix/store/lrpi07jaad7ff8d2i8yl3m7bln9g2agb-source.drv':
         specified: sha256-39/f3ueXey6M9pxoChcUZhLxvmE6t/u113oU5wju+5Y=
            got:    sha256-3vXJnLqQz60Sq1A8lLW0x6xAoN3DneFYVsaHAD0nzng=

From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] quartus-prime-lite.unwrapped: rewrite using exposed passthru attributes
Date: Thu, 06 Aug 2026 21:41:49 +0000
Message-ID: <546323.r4878349410@nixpkgs.nixlore.dev>
In-Reply-To: <546323@nixpkgs.nixlore.dev>
References: <546323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546323#pullrequestreview-4878349410
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

Not blockers, just some things I thought about when reading the patches:

1. Re: using a custom xdg-open. That's a nice solution! I worked around the same issue in another FPGA tool packaging effort by forcing the use of xdg desktop portal.

2. The deviceIds attrset that maps from friendly device name to ID feels a bit pointless. I think I'd prefer if the expression interface is the device IDs.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>

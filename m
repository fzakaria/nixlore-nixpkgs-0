From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamma-launcher: 2.5 -> 2.6
Date: Wed, 10 Dec 2025 02:58:47 +0000
Message-ID: <469424.r3560506124@nixpkgs.nixlore.dev>
In-Reply-To: <469424@nixpkgs.nixlore.dev>
References: <469424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469424#pullrequestreview-3560506124
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It _does_ look like [upstream is using `7zz`](https://github.com/Mord3rca/gamma-launcher/blob/448d1a36b2547da523ac834aaec39f9a11b38a6e/easy-install/Makefile#L9-L10), not sure how to reproduce the error you were getting, does it still work if `p7zip` is swapped for `_7zz`?

Otherwise LGTM

Reviewed-by: DrymarchonShaun <DrymarchonShaun@users.noreply.github.com>

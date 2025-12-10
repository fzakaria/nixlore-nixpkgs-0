From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamma-launcher: 2.5 -> 2.6
Date: Wed, 10 Dec 2025 12:35:40 +0000
Message-ID: <469424.c3636897908@nixpkgs.nixlore.dev>
In-Reply-To: <469424@nixpkgs.nixlore.dev>
References: <469424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469424#issuecomment-3636897908
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It _does_ look like [upstream is using `7zz`](https://github.com/Mord3rca/gamma-launcher/blob/448d1a36b2547da523ac834aaec39f9a11b38a6e/easy-install/Makefile#L9-L10), not sure how to reproduce the error you were getting, does it still work if `p7zip` is swapped for `_7zz`?

It appears they're using unrar as well. Should that be enabled in this package? It would mess with the licensing since it's unfree, but if some mod is compressed with rar, it should probably be added. I didn't notice any failures when I installed gamma with this package, but I also have 7zz globally with `enableUnfree`.

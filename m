From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression in 26.05: Serious visual corruption in multiple apps (Intel Sandy Bridge integrated GPU)
Date: Sun, 07 Jun 2026 19:31:45 +0000
Message-ID: <528561.c4643773912@nixpkgs.nixlore.dev>
In-Reply-To: <528561@nixpkgs.nixlore.dev>
References: <528561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528561#issuecomment-4643773912
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh thanks for the info that could be it!

For me, the regression happens somewhere between those two versions:
- `Linux 7.0.10, NixOS, 25.11 (Xantusia), 25.11.11422.25f538306313` -> Fine when I revert to it
- `Linux 7.0.11, NixOS, 26.05 (Yarara), 26.05.1183.6b316287bae2` -> Visual corruption

and the `nvd diff` between them does show that mesa went from `25.2.6` to `26.1.1`

I'll update to `26.1.2` when it's shipped and see if it fixes it

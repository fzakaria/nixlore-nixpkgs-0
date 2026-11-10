From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: fix system libraries
Date: Tue, 10 Nov 2026 21:39:08 +0000
Message-ID: <586408.c6779954582@nixpkgs.nixlore.dev>
In-Reply-To: <586408@nixpkgs.nixlore.dev>
References: <586408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586408#issuecomment-6779954582
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst I seem to be able to build `cook-cli` fine without the change? Shouldn't cargo refuse to build without it if it was needed?
I've done two updates on other packages requiring `awc-lc` and `zstd` and on both of them that was the case.

Or is this only the case with the PR adding back the cargo features?
Thanks by the way for merging that one I'm really grateful for that!

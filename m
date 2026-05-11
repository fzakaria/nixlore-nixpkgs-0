From: "kagurazaka-ayano" <kagurazaka-ayano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onnxruntime-1.24.4
Date: Mon, 11 May 2026 14:58:41 +0000
Message-ID: <517434.c4421879632@nixpkgs.nixlore.dev>
In-Reply-To: <517434@nixpkgs.nixlore.dev>
References: <517434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517434#issuecomment-4421879632
X-GitHub-Login: kagurazaka-ayano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an OOM killer set (on accident)?

I will check.

> spiked at ~82GB RAM for me on x86_64-linux and builds fine
> Maybe try with zram?

I only have 64G. I think in my last evaluation I disabled swap so that could be why.

> Garnix has this cached

If adding swap don't fix this I will try to add this cache to see if that works.

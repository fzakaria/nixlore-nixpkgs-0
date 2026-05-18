From: "ferguscollins" <ferguscollins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libretro: add melonDS DS core
Date: Mon, 18 May 2026 12:26:46 +0000
Message-ID: <521417.c4477643799@nixpkgs.nixlore.dev>
In-Reply-To: <521417@nixpkgs.nixlore.dev>
References: <521417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521417#issuecomment-4477643799
X-GitHub-Login: ferguscollins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Relaxing the `sandbox` is not the way to do it. If the build system is downloading artefacts during build I suggest you to do pre-download them before-hand.

Yes, agreed. I gave predownloading a quick go last night but was running into a cascade of build errors afterwards which I didn't write up here before I went to bed.


> BTW, there is already a PR to add melonds-ds: #475067.

Thanks, in that case I'll close this.

I'll push the changes I was making here when I get home for posterity's sake.

From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.14.2 -> 1.16.0
Date: Wed, 05 Nov 2025 17:38:32 +0000
Message-ID: <448725.c3492529258@nixpkgs.nixlore.dev>
In-Reply-To: <448725@nixpkgs.nixlore.dev>
References: <448725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448725#issuecomment-3492529258
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Notably, zerotier has now moved back to a free license (MPL2.0), with the exception of the "controller" code, which is now available under a [source-available license](https://github.com/zerotier/ZeroTierOne/blob/1.16.0/nonfree/LICENSE.md) that permits non-commercial use. I've put this behind a `enableUnfree` flag, as is done for some other packages in nixpkgs. I have built but not tested the unfree controller functionality. Besides that, I've tested that I can still communicate over my zerotier network on version 1.16.0.

Lovely, this means we will be able to download Hydra builds!

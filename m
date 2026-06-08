From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Mon, 08 Jun 2026 10:47:15 +0000
Message-ID: <528908.c4648079876@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-4648079876
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you should receive the beacon frames just fine.

I don't think that's true. you need NO-IR to even receive beacon frames. if the frequency is disabled, i can't see the AP at all. I have an AP that transmits on 6Ghz *only*, I know as a matter of fact I can't see that AP without setting the regdom.

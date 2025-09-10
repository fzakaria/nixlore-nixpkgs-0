From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: allow canbus_uuid instead of serial
Date: Wed, 10 Sep 2025 13:18:17 +0000
Message-ID: <439218.r3206128058@nixpkgs.nixlore.dev>
In-Reply-To: <439218@nixpkgs.nixlore.dev>
References: <439218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439218#pullrequestreview-3206128058
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this changes the assertion, but doesn't change the `firmwareFlasher` that this assertion is intended for.

@dguibert Have you tried running the generated `klipper-flash-${mcu}` binary? It looks like it wouldn't work. You might not have it enabled though (with `enableKlipperFlash = true`), maybe this assertion needs to be focused to only fail if it is enabled?

I'm not too sure how this module was intended to be setup either though, so I'll ping @cab404.

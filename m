From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: allow canbus_uuid instead of serial
Date: Wed, 10 Sep 2025 20:55:53 +0000
Message-ID: <439218.c3276522795@nixpkgs.nixlore.dev>
In-Reply-To: <439218@nixpkgs.nixlore.dev>
References: <439218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439218#issuecomment-3276522795
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think would make sense to update the assertion to guard on `enableKlipperFlash = true`, but I don't think we should allow for `canbus_uuid` until we update the code that generates the flasher to handle it.

Indeed this patch was first developped prior https://github.com/NixOS/nixpkgs/pull/243475. I've took time to rebased to submit it but missed the new `enableFlipperFlash` option.

I've updated the assertion to guard on `enableKlipperFlash = true` by filtering the firmwares.

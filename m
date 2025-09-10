From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: allow canbus_uuid instead of serial
Date: Wed, 10 Sep 2025 13:33:48 +0000
Message-ID: <439218.c3275009681@nixpkgs.nixlore.dev>
In-Reply-To: <439218@nixpkgs.nixlore.dev>
References: <439218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439218#issuecomment-3275009681
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dguibert Have you tried running the generated `klipper-flash-${mcu}` binary? It looks like it wouldn't work. You might not have it enabled though, maybe this assertion needs to be focused to only fail if `enableKlipperFlash = true`?

I've only micro-controller boards with DFU. The generated binary is not working for those (or I've not managed to use it).
This patch allows to generate a klipper.bin for the mcu and use it via canbus.

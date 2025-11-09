From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: allow canbus_uuid instead of serial
Date: Sun, 09 Nov 2025 20:11:32 +0000
Message-ID: <439218.c3508796202@nixpkgs.nixlore.dev>
In-Reply-To: <439218@nixpkgs.nixlore.dev>
References: <439218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439218#issuecomment-3508796202
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry @dguibert! I just noticed I forgot to get back to this PR. It looks like the problem you were running into though should be solved with #432658.

No, it does not. See my last commit where I've changed the guard for the assertion `firmware.enable` to `firmware.enableKlipperFlash` because for now the flash scripts only work when serial is defined.

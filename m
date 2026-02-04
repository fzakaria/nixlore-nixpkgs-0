From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: add option for disabling vulkan and libusb dependencies
Date: Wed, 04 Feb 2026 16:59:47 +0000
Message-ID: <485834.r3752204659@nixpkgs.nixlore.dev>
In-Reply-To: <485834@nixpkgs.nixlore.dev>
References: <485834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485834#pullrequestreview-3752204659
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested that flags are functional, though building with `libusbSupport = false;` results in two test failures: `main_testInitQuitSubSystem` and `mouse_getSetRelativeMouseMode`. That's a preexisting upstream bug so not blocking.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>

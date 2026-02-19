From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hardware.displaylink: fix unknown driver assertion
Date: Thu, 19 Feb 2026 05:33:37 +0000
Message-ID: <491981.c3924786079@nixpkgs.nixlore.dev>
In-Reply-To: <491981@nixpkgs.nixlore.dev>
References: <491981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491981#issuecomment-3924786079
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing: I don't have a displaylink device and don't really want to accept EULAs, etc., so my testing here has been limited. However, I was able to:

1. Add "displaylink" to my `videoDrivers` list.
2. Produce a correct xorg config file.
3. See that `services.xserver.drivers` now contains a driver with the name "displaylink".

So this should "fix" the issue.

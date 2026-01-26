From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.xpadneo: remove bluez from build inputs
Date: Mon, 26 Jan 2026 01:30:03 +0000
Message-ID: <482260.r3704416613@nixpkgs.nixlore.dev>
In-Reply-To: <482260@nixpkgs.nixlore.dev>
References: <482260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482260#pullrequestreview-3704416613
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks @mio-19! xpadneo, does require a bluetooth implementation, but yeah it looks like including bluez as a `buildInput` doesn't actually do anything. I opened a PR to enable it in the nixos module: https://github.com/NixOS/nixpkgs/pull/483838

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>

From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sun, 03 Aug 2025 01:04:40 +0000
Message-ID: <430267.c3146891242@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267#issuecomment-3146891242
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what I don't understand is why we can't have `ubootAppleM1` in nixpkgs while nixos-apple-silicon continues to ship uboot-asahi. This is not something you can accidentally use so it would not be a regression.

That would be akin to what we already do for mesa: We ship mesa-asahi-edge in nixos-apple-silicon, ~~but anyone looking to run upstream mesa can just do so~~ but you can switch between mesa and mesa-asahi-edge with `config.hardware.asahi.useExperimentalGPUDriver`

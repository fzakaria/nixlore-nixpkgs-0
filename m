From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix build on case-insensitive filesystems; add install check
Date: Wed, 24 Sep 2025 14:51:41 +0000
Message-ID: <445168.r3263316221@nixpkgs.nixlore.dev>
In-Reply-To: <445168@nixpkgs.nixlore.dev>
References: <445168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445168#pullrequestreview-3263316221
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks great, thank you! I have confirmed the build on `aarch64-darwin` with a case‐sensitive store (only with sandbox off – but that’s a separate matter), and `aarch64-linux`, so this should be good across all platforms.

Could you report this upstream? If we could link a bug report here so we know when it’s safe to remove it that would be excellent – otherwise we might just get an odd failure if the colliding file is renamed upstream – but I will be happy to merge this for now regardless. I will try to do so in a day or two, but you can ping me if I forget.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>

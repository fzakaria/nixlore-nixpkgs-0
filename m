From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weston: sddm not starting up with wayland following 15.0.0 update
Date: Wed, 04 Mar 2026 17:16:17 +0000
Message-ID: <496361.c3998955193@nixpkgs.nixlore.dev>
In-Reply-To: <496361@nixpkgs.nixlore.dev>
References: <496361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496361#issuecomment-3998955193
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you check `journalctl -b 0` for weston/sddm errors directly. On my system they are showing egl errors since I have an nvidia gpu.

If I start my system with nvk instead of the proprietary nvidia drivers sddm loads normally.

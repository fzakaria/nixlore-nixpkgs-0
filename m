From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.rtl8821cu: install module through modules_install
Date: Sun, 15 Nov 2026 06:15:54 +0000
Message-ID: <588465.c6890242838@nixpkgs.nixlore.dev>
In-Reply-To: <588465@nixpkgs.nixlore.dev>
References: <588465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588465#issuecomment-6890242838
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on what's in the read me, https://github.com/morrownr/8821cu-20210916, for this module, it would probably be a good idea to add a throw for kernels <6.12 to use `linuxPackages.rtw88` and for >=6.12 users to use the in-kernel `mac80211` driver instead.

rtw88 PR: https://github.com/NixOS/nixpkgs/pull/588490

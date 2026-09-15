From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: regression in amdgpu causes screen to freeze during boot
Date: Tue, 15 Sep 2026 08:05:47 +0000
Message-ID: <562919.c5676877670@nixpkgs.nixlore.dev>
In-Reply-To: <562919@nixpkgs.nixlore.dev>
References: <562919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562919#issuecomment-5676877670
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The affected .bin was fixed in [gitlab.com/kernel-firmware/linux-firmware/-/commit/a9f025fe99e7159c03879ff951e1a2a72686d884](https://gitlab.com/kernel-firmware/linux-firmware/-/commit/a9f025fe99e7159c03879ff951e1a2a72686d884), so maybe just pointing to it fixes it.

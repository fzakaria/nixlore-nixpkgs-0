From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Thu, 02 Apr 2026 02:21:20 +0000
Message-ID: <503451.c4174187378@nixpkgs.nixlore.dev>
In-Reply-To: <503451@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#issuecomment-4174187378
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit conflicted about the package naming here. Since there's already `bitwig-studio5` in Nixpkgs, is that deprecated? If so, we should probably drop it first. If not, naming this just `bitwig-studio` might be confusing.

There's also `bitwig-studio3` and `bitwig-studio4` - I wouldn't say any are deprecated so to speak. Bitwig Studio has a perpetual license model. [You buy the license and get 12 months of free updates, to which you can renew for another 12 months after.](https://www.bitwig.com/support/shop_license_activation/how-does-the-12-month-upgrade-plan-work-5/)

That being said, is it better to keep this as `bitwig-studio6` or rename it back to `bitwig-studio`? I'm honestly not sure myself which one would be better and would appreciate any further feedback on that matter since this is my first time contributing

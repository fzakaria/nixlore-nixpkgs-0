From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux
Date: Sat, 30 Aug 2025 13:33:01 +0000
Message-ID: <437788.c3239268948@nixpkgs.nixlore.dev>
In-Reply-To: <437788@nixpkgs.nixlore.dev>
References: <437788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437788#issuecomment-3239268948
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I guess it's my slow af system HDD forcing me to exclude nvme-cli from environment.systemPackages of the whole ISO I'm building. (See OP, step 5.)

However it's another error message proving my workaround.

But I'm wondering that it's necessary at all. I mean, we already set HIGHMEM4G:

https://github.com/NixOS/nixpkgs/blob/d08231a8299033c520b97ee8a320de73602f56e9/pkgs/os-specific/linux/kernel/common-config.nix#L114

But it happens only in some kind of debug options.

From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.ntfs: init at 0-unstable-2026-05-20, nixos/ntfs: add option to use new NTFS(NTFSPLUS) module
Date: Mon, 11 May 2026 18:34:35 +0000
Message-ID: <519075.c4423660653@nixpkgs.nixlore.dev>
In-Reply-To: <519075@nixpkgs.nixlore.dev>
References: <519075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519075#issuecomment-4423660653
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900
Okay. I won’t make it the default driver for the NTFS filesystem. If you like, you can continue using ntfs3 or ntfs-3g. However, I will provide an option for those interested to enable it.
This isn’t really an “out-of-tree module,” since the module was already merged during the Linux 7.1 merge window, and this is a backport maintained by the module’s author, Namjae Jeon.
The current `ntfs3` is far from perfect. It’s poorly maintained, causing my Windows system to run annoying disk checks sometimes during startup. That’s one of the reasons I wrote this pull request.

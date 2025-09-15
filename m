From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.apfs: 0.3.14 -> 0.3.15
Date: Mon, 15 Sep 2025 05:16:12 +0000
Message-ID: <442915.c3290519861@nixpkgs.nixlore.dev>
In-Reply-To: <442915@nixpkgs.nixlore.dev>
References: <442915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442915#issuecomment-3290519861
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see how this is useful since the information is already included in the kernel package itself

This is useful for knowing which kernel version this module is built for, from the outpath.

> Several other kernel packages in Nixpkgs don't do this

They should be.

> Example code in the NixOS wiki no longer includes the kernel version: https://wiki.nixos.org/w/index.php?title=Linux_kernel&oldid=17621#Packaging_out-of-tree_kernel_modules

NixOS wiki doesn't necessarily always follow the convention we set on Nixpkgs.

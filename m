From: "saygo-png" <saygo-png@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: low-hanging fruits / cleanups
Date: Wed, 12 Nov 2025 17:54:47 +0000
Message-ID: <448835.c3523173569@nixpkgs.nixlore.dev>
In-Reply-To: <448835@nixpkgs.nixlore.dev>
References: <448835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448835#issuecomment-3523173569
X-GitHub-Login: saygo-png
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change has broken the docs page at https://github.com/NixOS/nixpkgs/blob/5d2aef6a2766b8d97f520563aace1c9b7f538051/doc/packages/linux.section.md

the links to manual-build are now a 404 (I think the commit hash has to be changed)
It may be better to use a non hashed link like https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/generic.nix so the link points to an up to date version. This does pose the risk of bitrotting though as it is not pinned so it will 404 if files are moved around.

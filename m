From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbsd.makefs: fix build on Linux
Date: Wed, 11 Nov 2026 20:56:33 +0000
Message-ID: <586808.c6806858399@nixpkgs.nixlore.dev>
In-Reply-To: <586808@nixpkgs.nixlore.dev>
References: <586808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586808#issuecomment-6806858399
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like over in nixbsd we use the freebsd makefs tool in order to generate openbsd filesystem images from a linux host. https://github.com/nix-community/nixbsd/blob/fa821ab6c2a09dfb0411cbe52df25fe878b0f8b4/modules/virtualisation/qemu-vm.nix#L262

This could definitely be a good change but given that this seems to have been motivated by just zhf I am hesitant to merge it. This should probably not get touched until someone is ready to actually do interesting things with openbsd.

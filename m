From: "unlsycn" <unlsycn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: add support for extra UEFI drivers
Date: Mon, 22 Dec 2025 02:35:40 +0000
Message-ID: <459977.c3680108028@nixpkgs.nixlore.dev>
In-Reply-To: <459977@nixpkgs.nixlore.dev>
References: <459977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459977#issuecomment-3680108028
X-GitHub-Login: unlsycn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any reason not to just use `boot.loader.systemd-boot.extraFiles`?

`boot.loader.systemd-boot.extraFiles` is used to add files to `$BOOT` and the EFI drivers should be placed in `$ESP`

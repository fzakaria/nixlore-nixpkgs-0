From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disk_indicator: fix version, license
Date: Wed, 29 Jul 2026 12:52:56 +0000
Message-ID: <546923.rc3674389883@nixpkgs.nixlore.dev>
In-Reply-To: <546923.patch.96539b04e122@nixpkgs.nixlore.dev>
References: <546923@nixpkgs.nixlore.dev> <546923.patch.96539b04e122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546923#discussion_r3674389883
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disk_indicator/package.nix b/pkgs/by-name/di/disk_indicator/package.nix

Why is `configure.sh` run in `postConfigure`? This doesn't make much sense.

Also, wasn't there something like `autoPatchShebangsHook` or whatever?

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove assert on linux
Date: Thu, 24 Jul 2025 11:13:54 +0000
Message-ID: <427219.c3113059902@nixpkgs.nixlore.dev>
In-Reply-To: <427219@nixpkgs.nixlore.dev>
References: <427219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427219#issuecomment-3113059902
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The platforms look very wrong:

```
$ nix eval -f. linux_rpi4.meta.platforms
[ "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "armv6l-netbsd" "armv7a-netbsd" "armv7l-netbsd" "arm-none" "armv6l-none" "aarch64-darwin" "aarch64-freebsd" "aarch64-genode" "aarch64-linux" "aarch64-netbsd" "aarch64_be-none" "aarch64-none" "aarch64-windows" ]
```

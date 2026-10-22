From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: bcachefs-tools
Date: Thu, 22 Oct 2026 14:20:40 +0000
Message-ID: <458071.c6343070495@nixpkgs.nixlore.dev>
In-Reply-To: <458071@nixpkgs.nixlore.dev>
References: <458071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458071#issuecomment-6343070495
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just hit this.

Seems to only occur when my machine is under heavy load.
Can reproduce fairly consistently if I kick off 10+ builds at once.

`patchelf` fails but the build keeps going:
https://github.com/NixOS/nixpkgs/blob/40bfa3449625318cf4c0ab2655e44843acd736d1/pkgs/development/tools/misc/patchelf/setup-hook.sh#L18

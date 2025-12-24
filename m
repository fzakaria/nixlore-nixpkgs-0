From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: add parallel to allow use of '-j' flag
Date: Wed, 24 Dec 2025 03:20:13 +0000
Message-ID: <470747.c3688531448@nixpkgs.nixlore.dev>
In-Reply-To: <470747@nixpkgs.nixlore.dev>
References: <470747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470747#issuecomment-3688531448
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name of the attribute in stdenv.mkDerivation's argument is `enableParallelBuilding` (not `enableParrallelBuilds`), which indeed is not present here.

GNU parallel is in fact required for parallel builds, though. (https://gitlab.com/kernel-firmware/linux-firmware/-/blob/main/copy-firmware.sh)

From: "GnomedDev" <GnomedDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: Contains x86_64-linux binaries on aarch64-linux
Date: Fri, 17 Jul 2026 07:39:25 +0000
Message-ID: <430486.c5000251273@nixpkgs.nixlore.dev>
In-Reply-To: <430486@nixpkgs.nixlore.dev>
References: <430486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430486#issuecomment-5000251273
X-GitHub-Login: GnomedDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For an update, I attempted this for a while but the Nix build environment mixed with the foreign codebase of AOSP combined with what seems to be an unsupported build type (building just the toolchain) was too much for me. My code is up on https://github.com/GnomedDev/nix-android-sdk with an abandoned branch called `multi-fetch` attempting to split the source download into multiple derviations for hash reasons.

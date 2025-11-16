From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlton related changes
Date: Sun, 16 Nov 2025 00:41:43 +0000
Message-ID: <462095.c3537202340@nixpkgs.nixlore.dev>
In-Reply-To: <462095@nixpkgs.nixlore.dev>
References: <462095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462095#issuecomment-3537202340
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this PR also gives us `lunarml` and `smlpkg` support on `aarch64-linux` for free, since both depend on mlton's platforms ([lunarml](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/lu/lunarml/package.nix#L60), [smlpkg](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/sm/smlpkg/package.nix#L46))

both built on `aarch64-linux` and seem to be working

From: "sylfn" <sylfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-serve: Can't locate Nix/Config.pm in @INC (you may need to install the Nix::Config module)
Date: Mon, 07 Dec 2026 09:59:09 +0000
Message-ID: <596437.c7478407623@nixpkgs.nixlore.dev>
In-Reply-To: <596437@nixpkgs.nixlore.dev>
References: <596437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596437#issuecomment-7478407623
X-GitHub-Login: sylfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This workaround works for x86_64-linux, but not aarch64-linux, as I mentioned in the issue description. Another workaround for this issue is to pin to a known-good version of nixpkgs, which for me was `https://releases.nixos.org/nixos/unstable/nixos-26.11pre1097682.02c087f3fe67/nixexprs.tar.xz` (maybe don't do this if you're exposing `nix-serve` to the open web)

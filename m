From: "AlexAntonik" <AlexAntonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nih-plug: fix license
Date: Sun, 27 Sep 2026 15:51:42 +0000
Message-ID: <567505.rc4115972789@nixpkgs.nixlore.dev>
In-Reply-To: <567505.rc4115858283@nixpkgs.nixlore.dev>
References: <567505@nixpkgs.nixlore.dev> <567505.rc4115858283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567505#discussion_r4115972789
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nih-plug/package.nix b/pkgs/by-name/ni/nih-plug/package.nix
> @@ -160,7 +160,7 @@ rustPlatform.buildRustPackage rec {
>      # `GPL-3.0-or-later` in its `Cargo.toml`, and the produced bundles link
>      # `vst3-sys` which is also GPLv3+. The binaries shipped by this
>      # derivation are therefore GPLv3+.

I overlooked the existing comment, thanks. I also think it's more accurate to mention both ISC and GPL here rather than implying that the whole codebase is GPL.

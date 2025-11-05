From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt6801: kernel build errors in 6.17.5
Date: Wed, 05 Nov 2025 13:33:29 +0000
Message-ID: <457272.c3491250223@nixpkgs.nixlore.dev>
In-Reply-To: <457272@nixpkgs.nixlore.dev>
References: <457272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457272#issuecomment-3491250223
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can apply patches, among other options, with the `patches` attribute in `stdenv.mkDerivation`. This attribute can be overridden with `overrideAttrs`.

The package for the yt6801 module [already does this](https://github.com/NixOS/nixpkgs/blob/e50c24bedb2801d7a8a248c1a0fa4f715458c1db/pkgs/os-specific/linux/yt6801/default.nix#L31) with two patches for 6.15-16, these patches look like they should be applicable here.

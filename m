From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchaudio: fix darwin build
Date: Mon, 06 Apr 2026 23:28:17 +0000
Message-ID: <507113.rc3042166490@nixpkgs.nixlore.dev>
In-Reply-To: <507113.rc3042154862@nixpkgs.nixlore.dev>
References: <507113@nixpkgs.nixlore.dev> <507113.rc3042154862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507113#discussion_r3042166490
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
> @@ -73,7 +76,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
>      # Fails on aarch64-linux with:

Yes, it's an `x86_64-linux`  feature.
I updated the comment.

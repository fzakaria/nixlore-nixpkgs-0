From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: Enable plugins
Date: Tue, 30 Jun 2026 00:07:54 +0000
Message-ID: <536419.rc3495390310@nixpkgs.nixlore.dev>
In-Reply-To: <536419.rc3488744208@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev> <536419.rc3488744208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419#discussion_r3495390310
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -53,57 +87,104 @@ stdenv.mkDerivation rec {
> [...]
> +    # Additional plugins
>      (lib.cmakeBool "USEUCD" withUCD)
>      (lib.cmakeBool "COLORER" withColorer)
>      (lib.cmakeBool "MULTIARC" withMultiArc)
>      (lib.cmakeBool "NETROCKS" withNetRocks)
> +    (lib.cmakeBool "AWS_S3" (withNetRocks && withAWS))
> +    (lib.cmakeBool "IMAGEVIEWER" withImageViewer)
> +    (lib.cmakeBool "ADB" withADB)

Added

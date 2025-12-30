From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] gnupg: 2.4.8 -> 2.4.9, update freepg patches
Date: Tue, 30 Dec 2025 22:18:11 +0000
Message-ID: <475065.rc2654003988@nixpkgs.nixlore.dev>
In-Reply-To: <475065.patch.88088f7841b1@nixpkgs.nixlore.dev>
References: <475065@nixpkgs.nixlore.dev> <475065.patch.88088f7841b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475065#discussion_r2654003988
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
> @@ -103,6 +104,45 @@ stdenv.mkDerivation rec {
>      # we can include just the configure changes relevant to the static patch
>      # in the patch file.
>      ./static.patch
> +
> +    # Fix for memory leak that is expected to be included in 2.4.9
> +    (fetchpatch {

yep, this is there

From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_sdr-j-fm:_3.16-unstable-2023-12-07_=E2=86=92_3.?= =?utf-8?q?20-2025-10-07?=
Date: Tue, 14 Oct 2025 17:56:40 +0000
Message-ID: <448315.rc2430008734@nixpkgs.nixlore.dev>
In-Reply-To: <448315.patch.3a633edf3184@nixpkgs.nixlore.dev>
References: <448315@nixpkgs.nixlore.dev> <448315.patch.3a633edf3184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448315#discussion_r2430008734
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdr-j-fm/package.nix b/pkgs/by-name/sd/sdr-j-fm/package.nix
> @@ -17,23 +16,15 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "sdr-j-fm";
> -  version = "3.20";
> +  version = "3.20-2025-10-07";

Ah, `unstable-` missed.

From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.40 -> 0.0.42
Date: Thu, 24 Sep 2026 12:40:11 +0000
Message-ID: <566494.rc4093688034@nixpkgs.nixlore.dev>
In-Reply-To: <566494.patch.a53ff8767538@nixpkgs.nixlore.dev>
References: <566494@nixpkgs.nixlore.dev> <566494.patch.a53ff8767538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566494#discussion_r4093688034
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
> @@ -28,8 +28,14 @@ stdenv.mkDerivation (
>    finalAttrs:
>    let
>      appName = "T3 Code (Alpha)";
> -    electron = electron_43;
> +    electron = electron_44;
>      pnpm = pnpm_11;
> +    spdxLicenseListData = fetchFromGitHub {

We have this as separate package spdx-license-list-data

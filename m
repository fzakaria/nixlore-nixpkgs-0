From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rapt-ble: 0.1.2 -> 2.0.0
Date: Tue, 08 Sep 2026 00:07:00 +0000
Message-ID: <560630.rc3953269969@nixpkgs.nixlore.dev>
In-Reply-To: <560630.patch.5533febb20a4@nixpkgs.nixlore.dev>
References: <560630@nixpkgs.nixlore.dev> <560630.patch.5533febb20a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560630#discussion_r3953269969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapt-ble/default.nix b/pkgs/development/python-modules/rapt-ble/default.nix
> @@ -42,8 +42,8 @@ buildPythonPackage rec {
>    meta = {
>      description = "Library for RAPT Pill hydrometer BLE devices";
>      homepage = "https://github.com/sairon/rapt-ble";
> -    changelog = "https://github.com/sairon/rapt-ble/blob/v${version}/CHANGELOG.md";
> +    changelog = "https://github.com/sairon/rapt-ble/blob/${finalAttrs.src.tag}/CHANGELOG.md";

Should be https://github.com/sairon/rapt-ble/releases/tag/v2.0.0 now

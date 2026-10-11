From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] various: fix `meta.changelog` in orphaned packages, batch 2
Date: Sun, 11 Oct 2026 04:11:47 +0000
Message-ID: <516067.rc4240216417@nixpkgs.nixlore.dev>
In-Reply-To: <516067.rc4239799263@nixpkgs.nixlore.dev>
References: <516067@nixpkgs.nixlore.dev> <516067.rc4239799263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516067#discussion_r4240216417
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-sqlvirtualmachine/default.nix b/pkgs/development/python-modules/azure-mgmt-sqlvirtualmachine/default.nix
> @@ -40,7 +40,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "Microsoft Azure SQL Virtual Machine Management Client Library for Python";
>      homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/sql/azure-mgmt-sqlvirtualmachine";
> -    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-sqlvirtualmachine_${version}/sdk/sql/azure-mgmt-sqlvirtualmachine/CHANGELOG.md";
> +    # changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-sqlvirtualmachine_${version}/sdk/sql/azure-mgmt-sqlvirtualmachine/CHANGELOG.md";

the package must've been updated since i last checked

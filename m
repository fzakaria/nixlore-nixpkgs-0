From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tornado: disable timing-sensitive test
Date: Fri, 04 Dec 2026 17:31:21 +0000
Message-ID: <597573.rc4803364052@nixpkgs.nixlore.dev>
In-Reply-To: <597573.patch.477c143170b5@nixpkgs.nixlore.dev>
References: <597573@nixpkgs.nixlore.dev> <597573.patch.477c143170b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597573#discussion_r4803364052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
> @@ -43,6 +43,11 @@ buildPythonPackage (finalAttrs: {
>      "maint/test"
>    ];
>  
> +  disabledTests = [

I am more a fan of disabledTestPaths with this test after the ::

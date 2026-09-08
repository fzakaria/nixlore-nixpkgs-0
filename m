From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rapt-ble: 0.1.2 -> 2.0.0
Date: Tue, 08 Sep 2026 00:06:56 +0000
Message-ID: <560630.rc3953269672@nixpkgs.nixlore.dev>
In-Reply-To: <560630.patch.5533febb20a4@nixpkgs.nixlore.dev>
References: <560630@nixpkgs.nixlore.dev> <560630.patch.5533febb20a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560630#discussion_r3953269672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapt-ble/default.nix b/pkgs/development/python-modules/rapt-ble/default.nix
> @@ -11,16 +11,16 @@
>    sensor-state-data,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "rapt-ble";
> -  version = "0.1.2";
> +  version = "2.0.0";

I am not sure if we just want to go to 1.0.0

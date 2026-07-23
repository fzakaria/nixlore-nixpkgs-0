From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] canaille: 0.2.7 -> 0.3.6
Date: Thu, 23 Jul 2026 20:54:11 +0000
Message-ID: <534234.rc3641328305@nixpkgs.nixlore.dev>
In-Reply-To: <534234.r4768125635@nixpkgs.nixlore.dev>
References: <534234@nixpkgs.nixlore.dev> <534234.r4768125635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534234#discussion_r3641328305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wtforms/default.nix b/pkgs/development/python-modules/wtforms/default.nix
> @@ -18,25 +18,25 @@
>    pytestCheckHook,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "wtforms";
> -  version = "3.2.1";
> +  version = "3.3.0b3";

This is a pre-release. The last stable release is 3.2.2

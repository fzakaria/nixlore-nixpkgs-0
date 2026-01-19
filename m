From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] treewide: remove superfluous pythonOlder "3.10"
Date: Mon, 19 Jan 2026 17:01:55 +0000
Message-ID: <481668.rc2705555802@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668#discussion_r2705555802
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix
> @@ -34,7 +33,7 @@ buildPythonPackage {
>  
>    src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;
>  
> -  disabled = (pythonOlder "3.10") || (pythonAtLeast "3.15");

and here

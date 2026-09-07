From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awscli: 1.44.21 -> 1.45.56
Date: Mon, 07 Sep 2026 16:32:20 +0000
Message-ID: <547241.rc3951426623@nixpkgs.nixlore.dev>
In-Reply-To: <547241.rc3941839901@nixpkgs.nixlore.dev>
References: <547241@nixpkgs.nixlore.dev> <547241.rc3941839901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547241#discussion_r3951426623
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
> @@ -18,16 +18,16 @@
>    pytestCheckHook,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "botocore";
> -  version = "1.42.31"; # N.B: if you change this, change boto3 and awscli to a matching version

I disabled the unsupported tests, it should be fixed

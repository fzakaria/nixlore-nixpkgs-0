From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyrr: drop
Date: Fri, 13 Feb 2026 00:35:46 +0000
Message-ID: <489607.rc2801714095@nixpkgs.nixlore.dev>
In-Reply-To: <489607.patch.5d08d2eb0240@nixpkgs.nixlore.dev>
References: <489607@nixpkgs.nixlore.dev> <489607.patch.5d08d2eb0240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489607#discussion_r2801714095
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrr/default.nix b/pkgs/development/python-modules/pyrr/default.nix
> @@ -2,27 +2,63 @@
> [...]
>      multipledispatch
>      numpy
>    ];
>  
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  disabledTests = [
> +    # Incompatible with NumPy 2.0+ (numpy.math removed) and multipledispatch

This means the package is straight broken? Maybe drop it instead...

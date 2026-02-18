From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyrr: drop
Date: Wed, 18 Feb 2026 02:29:43 +0000
Message-ID: <489607.rc2820014309@nixpkgs.nixlore.dev>
In-Reply-To: <489607.rc2801714095@nixpkgs.nixlore.dev>
References: <489607@nixpkgs.nixlore.dev> <489607.rc2801714095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489607#discussion_r2820014309
X-GitHub-Login: qweered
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

Cant drop, friture depends on it

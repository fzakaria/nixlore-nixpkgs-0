From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-key-value-aio: drop pytest-xdist due to test crashes
Date: Wed, 28 Jan 2026 20:45:19 +0000
Message-ID: <484275.rc2738536606@nixpkgs.nixlore.dev>
In-Reply-To: <484275.rc2738458592@nixpkgs.nixlore.dev>
References: <484275@nixpkgs.nixlore.dev> <484275.rc2738458592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484275#discussion_r2738536606
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-key-value-aio/default.nix b/pkgs/development/python-modules/py-key-value-aio/default.nix
> @@ -176,13 +182,18 @@ buildPythonPackage (finalAttrs: {
>    ++ finalAttrs.passthru.optional-dependencies.rocksdb
>    ++ finalAttrs.passthru.optional-dependencies.wrappers-encryption;
>  
> +  # Worker crashes
> +  # https://github.com/strawgate/py-key-value/issues/266
> +

Misunderstood what you wanted. (Did I look at the github diff? No. I was going by the email.)

See if it looks right to you now.

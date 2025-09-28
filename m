From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynacl: 1.5.0 -> 1.6.0; adopt
Date: Sun, 28 Sep 2025 19:26:20 +0000
Message-ID: <446510.rc2386291455@nixpkgs.nixlore.dev>
In-Reply-To: <446510.patch.74ddb2ff68f8@nixpkgs.nixlore.dev>
References: <446510@nixpkgs.nixlore.dev> <446510.patch.74ddb2ff68f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446510#discussion_r2386291455
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
> @@ -1,62 +1,65 @@
> [...]
> +  # and is indeed needed in both when cross-compiling
> +  dependencies = [ cffi ];
> +
>    nativeBuildInputs = [ sphinxHook ];
>  
>    buildInputs = [ libsodium ];
>  
> -  propagatedNativeBuildInputs = [ cffi ];

Removing this will have to be tested thoroughly, i.e. in python-updates.

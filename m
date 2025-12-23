From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.qtile{,-extras}: 0.34.0 -> 0.34.1
Date: Tue, 23 Dec 2025 22:08:39 +0000
Message-ID: <470821.rc2644352794@nixpkgs.nixlore.dev>
In-Reply-To: <470821.rc2643097060@nixpkgs.nixlore.dev>
References: <470821@nixpkgs.nixlore.dev> <470821.rc2643097060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470821#discussion_r2644352794
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
> @@ -23,16 +23,18 @@
> [...]
>      owner = "elParaguayo";
>      repo = "qtile-extras";
>      tag = "v${version}";
> -    hash = "sha256-hDbNp9izcv8oaLkBbyjsY7vWZpC3vbuMlXi14cMOC3M=";
> +    hash = "sha256-CtmTZmUQlqkDPd++n3fPbRB4z1NA4ZxnmIR84IjsURw=";
>    };
>  
> +  patches = [ ./fix-eval-value-unpack.patch ];

patch was merge a few day ago, so we can use a fetchpatch now

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typing-extensions: 4.14.1 -> 4.15.0
Date: Wed, 24 Sep 2025 12:56:05 +0000
Message-ID: <439135.rc2375704339@nixpkgs.nixlore.dev>
In-Reply-To: <439135.patch.eb0701c0379b@nixpkgs.nixlore.dev>
References: <439135@nixpkgs.nixlore.dev> <439135.patch.eb0701c0379b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439135#discussion_r2375704339
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-extensions/default.nix b/pkgs/development/python-modules/typing-extensions/default.nix
> @@ -11,14 +11,14 @@
> [...]
>      owner = "python";
>      repo = "typing_extensions";
>      tag = version;
> -    hash = "sha256-KzfxVUgPN1cLg73A3TC2zQjYfeLc8x9TtbLmOfmlOkY=";
> +    hash = "sha256-3oAlwvNSJ7NhPiHekh4SJI99cPFh29KCCR9314QzsvQ=";
>    };
>  
>    nativeBuildInputs = [ flit-core ];

```suggestion
  build-system = [ flit-core ];
```

From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-source: init
Date: Mon, 09 Feb 2026 02:40:45 +0000
Message-ID: <482877.rc2780341437@nixpkgs.nixlore.dev>
In-Reply-To: <482877.rc2780303152@nixpkgs.nixlore.dev>
References: <482877@nixpkgs.nixlore.dev> <482877.rc2780303152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482877#discussion_r2780341437
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
> @@ -0,0 +1,216 @@
> [...]
> +      ps: with ps; [
> +        httplib2
> +        six
> +      ]
> +    )
> +  );
> +
> +  src =

```
this path will be fetched (291.4 MiB download, 1.6 GiB unpacked):                       /nix/store/qsvv84j7p9jidwp28k4h3i5syaskpai2-dart-source-deps
```

From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-source: init
Date: Mon, 09 Feb 2026 02:16:47 +0000
Message-ID: <482877.rc2780302320@nixpkgs.nixlore.dev>
In-Reply-To: <482877.r3770885505@nixpkgs.nixlore.dev>
References: <482877@nixpkgs.nixlore.dev> <482877.r3770885505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482877#discussion_r2780302320
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dart-source/package.nix b/pkgs/by-name/da/dart-source/package.nix
> @@ -0,0 +1,216 @@
> [...]
> +  python3 = (
> +    python312.withPackages (
> +      ps: with ps; [
> +        httplib2
> +        six
> +      ]
> +    )
> +  );

Unnecessary parentheses
```suggestion
  python3 = python312.withPackages (
    ps: with ps; [
      httplib2
      six
    ]
  );
```

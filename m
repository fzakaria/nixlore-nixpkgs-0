From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Sun, 20 Sep 2026 12:20:28 +0000
Message-ID: <561437.rc4056921739@nixpkgs.nixlore.dev>
In-Reply-To: <561437.patch.ac3c547cfd58@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev> <561437.patch.ac3c547cfd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437#discussion_r4056921739
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actionlint/package.nix b/pkgs/by-name/ac/actionlint/package.nix
> @@ -5,34 +5,70 @@
> [...]
>      makeWrapper
> -    ronn
> +    pandoc
>      installShellFiles
>    ];
>  
> +  nativeCheckInputs = [
> +    git

This can probably be `gitMinimal`?

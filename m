From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-stack: 0.0.4 -> 0.1.0
Date: Thu, 30 Jul 2026 11:41:06 +0000
Message-ID: <547342.rc3682359660@nixpkgs.nixlore.dev>
In-Reply-To: <547342.patch.46eb197f580c@nixpkgs.nixlore.dev>
References: <547342@nixpkgs.nixlore.dev> <547342.patch.46eb197f580c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547342#discussion_r3682359660
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-stack/package.nix b/pkgs/by-name/gh/gh-stack/package.nix
> @@ -4,22 +4,27 @@
> [...]
>    };
>  
> -  vendorHash = "sha256-JnuqORtdW+xz8pAGAFXdjRey8jCEj+miJiyfY7gzRSU=";
> +  vendorHash = "sha256-0Xtr/MOpX4u5GnbRdNxKPA0GpSzi8PIbVc9MmP05De4=";
> +
> +  nativeBuildInputs = [
> +    git
> +  ];

```suggestion
  nativeCheckInputs = [ gitMinimal ];
```

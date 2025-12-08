From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rtl88x2bu: unstable-2025-05-29 -> unstable-2025-12-4
Date: Mon, 08 Dec 2025 02:02:25 +0000
Message-ID: <467938.rc2596827893@nixpkgs.nixlore.dev>
In-Reply-To: <467938.patch.9b4efbec266c@nixpkgs.nixlore.dev>
References: <467938@nixpkgs.nixlore.dev> <467938.patch.9b4efbec266c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467938#discussion_r2596827893
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
> @@ -38,10 +38,12 @@ stdenv.mkDerivation {
> [...]
>      license = licenses.gpl2Only;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ otavio ];
> -    broken = kernel.kernelAtLeast "6.17";
> +    maintainers = with maintainers; [
> +      otavio
> +      claymorwan
> +    ];

```suggestion
    ];
    broken = kernel.kernelOlder "5.11";
```

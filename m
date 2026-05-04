From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlybird: 4.0.0 -> 4.6.0
Date: Mon, 04 May 2026 14:43:06 +0000
Message-ID: <516358.rc3182352737@nixpkgs.nixlore.dev>
In-Reply-To: <516358.patch.4c802b67ad53@nixpkgs.nixlore.dev>
References: <516358@nixpkgs.nixlore.dev> <516358.patch.4c802b67ad53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516358#discussion_r3182352737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earlybird/package.nix b/pkgs/by-name/ea/earlybird/package.nix
> @@ -2,32 +2,61 @@
> [...]
>    ldflags = [
>      "-s"
>      "-w"
>    ];
>  
> +  nativeBuildInputs = [
> +    makeWrapper
> +    git

```suggestion
    gitMinimal
```

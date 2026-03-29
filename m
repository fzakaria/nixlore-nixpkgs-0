From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cwal: 0.7.0 -> 0.8.2
Date: Sun, 29 Mar 2026 20:39:34 +0000
Message-ID: <504615.rc3006742619@nixpkgs.nixlore.dev>
In-Reply-To: <504615.patch.ef36169f1721@nixpkgs.nixlore.dev>
References: <504615@nixpkgs.nixlore.dev> <504615.patch.ef36169f1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504615#discussion_r3006742619
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwal/package.nix b/pkgs/by-name/cw/cwal/package.nix
> @@ -7,24 +7,26 @@
> [...]
>    };
>  
>    strictDeps = true;
>  
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> +    makeWrapper

```suggestion
    makeBinaryWrapper
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 3.4.2 -> 4.1.1
Date: Fri, 24 Oct 2025 21:50:25 +0000
Message-ID: <451380.rc2462091670@nixpkgs.nixlore.dev>
In-Reply-To: <451380.patch.969bd4539c2c@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev> <451380.patch.969bd4539c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380#discussion_r2462091670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -3,63 +3,41 @@
> [...]
>      ytmusicapi
>    ];
>  
>    build-system = with python3Packages; [
> -    pip
>      setuptools
> -    wheel
> +    pip

```suggestion
```
that should not be required

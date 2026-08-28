From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot: 1.24.5 -> 1.25.0
Date: Fri, 28 Aug 2026 21:17:22 +0000
Message-ID: <557308.rc3884104731@nixpkgs.nixlore.dev>
In-Reply-To: <557308.patch.3092217d8d29@nixpkgs.nixlore.dev>
References: <557308@nixpkgs.nixlore.dev> <557308.patch.3092217d8d29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557308#discussion_r3884104731
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coroot/package.nix b/pkgs/by-name/co/coroot/package.nix
> @@ -11,13 +11,13 @@
> [...]
>    pname = "coroot";
> -  version = "1.24.5";
> +  version = "1.25.0";
>  
>    src = fetchFromGitHub {
>      owner = "coroot";
>      repo = "coroot";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
Wouldn't hurt to fix this while we're here.

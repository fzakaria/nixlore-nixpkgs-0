From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Extract xiso init
Date: Sat, 28 Mar 2026 06:37:40 +0000
Message-ID: <504292.rc3004360936@nixpkgs.nixlore.dev>
In-Reply-To: <504292.patch.47f8355c8a0b@nixpkgs.nixlore.dev>
References: <504292@nixpkgs.nixlore.dev> <504292.patch.47f8355c8a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504292#discussion_r3004360936
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extract-xiso/package.nix b/pkgs/by-name/ex/extract-xiso/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "A command line utility created by in to allow the creation, modification, and extraction of XISOs (Xbox ISOs).";
> +    homepage = "https://github.com/XboxDev/${finalAttrs.pname}";
> +    # the project is under a modified BSD licence. TODO figure this out what to mark it as
> +    #license = licenses.mit;
> +    platforms = platforms.unix;

```suggestion
    platforms = lib.platforms.unix;
```

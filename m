From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Sat, 01 Nov 2025 18:20:53 +0000
Message-ID: <455919.rc2483828093@nixpkgs.nixlore.dev>
In-Reply-To: <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev> <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#discussion_r2483828093
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
> @@ -13,8 +13,12 @@
> [...]
>    libXrandr,
> -}:
>  
> +  buildVST3 ? true,
> +  buildLV2 ? true,
> +  buildCLAP ? true,
> +  buildStandalone ? true,
> +}:

Would make the diff a bit more intuitive:


```suggestion
}:

```

And also people are used to this space.

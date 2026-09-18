From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: 0.9.0 -> 0.9.1
Date: Fri, 18 Sep 2026 18:02:46 +0000
Message-ID: <564667.rc4049358266@nixpkgs.nixlore.dev>
In-Reply-To: <564667.patch.2a975ca5ed95@nixpkgs.nixlore.dev>
References: <564667@nixpkgs.nixlore.dev> <564667.patch.2a975ca5ed95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564667#discussion_r4049358266
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
> @@ -13,28 +13,28 @@
> [...]
>      fetchAll = true;
> -    hash = "sha256-PnM+hZIlLyQwK8vJgd/Bhjt1lNIz06T8FahwliRmMrY=";
> +    hash = "sha256-Cy0DdSvce+fhOFIfxHMQGF2b2j16UkS27UpGbfC42XI=";
>    };
>  
>    nativeBuildInputs = [
> -    zig_0_15.hook
> +    zig_0_16.hook

I think you can replace this with only `zig_0_16`.

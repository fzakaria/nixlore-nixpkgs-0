From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuist: 4.53.4 -> 4.79.7
Date: Tue, 30 Sep 2025 06:50:53 +0000
Message-ID: <439146.rc2390047562@nixpkgs.nixlore.dev>
In-Reply-To: <439146.patch.69f0824c8c7c@nixpkgs.nixlore.dev>
References: <439146@nixpkgs.nixlore.dev> <439146.patch.69f0824c8c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439146#discussion_r2390047562
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuist/package.nix b/pkgs/by-name/tu/tuist/package.nix
> @@ -8,18 +8,14 @@
> [...]
> +    hash = "sha256-afZToryR7SXLlS/MKFuQFoBv2JQAaF4bHvEk5tO6xiw=";
>    };
>  
>    dontUnpack = true;
> -  dontPatch = true;
> -  dontConfigure = true;
> -  dontBuild = true;
> -  dontFixup = true;

why remove these?

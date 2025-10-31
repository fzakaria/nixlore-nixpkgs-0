From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typespec: 1.4.0 -> 1.5.0
Date: Fri, 31 Oct 2025 11:06:23 +0000
Message-ID: <450209.rc2481059178@nixpkgs.nixlore.dev>
In-Reply-To: <450209.rc2476828619@nixpkgs.nixlore.dev>
References: <450209@nixpkgs.nixlore.dev> <450209.rc2476828619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450209#discussion_r2481059178
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typespec/package.nix b/pkgs/by-name/ty/typespec/package.nix
> @@ -39,14 +39,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        postPatch
>        ;
>      fetcherVersion = 1;
> -    hash = "sha256-/Y7KhdNeyUV2CQQWjhYBDDT24oE6UdBO6HTweUUaNqc=";
> +    hash = "sha256-5q8tYiY2lhuyfD0Dy/WspY20Tdsqzo9gCSjLK8OoNvM=";

The updating fetcher PR has now merged.
Please rebase to the latest `master` branch and regenerate the hash. 🙏

From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.27.0 -> 2.28.1
Date: Fri, 14 Aug 2026 08:32:49 +0000
Message-ID: <552487.rc3782253594@nixpkgs.nixlore.dev>
In-Reply-To: <552487.patch.cc295966e740@nixpkgs.nixlore.dev>
References: <552487@nixpkgs.nixlore.dev> <552487.patch.cc295966e740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552487#discussion_r3782253594
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
> @@ -13,14 +13,14 @@
> [...]
> +  npmDepsHash = "sha256-UJQMlmDM17f0TreR8kUvZBOMzoNGFV+uxUs8WXr2XfU=";
>  
>    src = fetchFromGitHub {
>      owner = "ZenNotes";
>      repo = "zennotes";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-ViZHSH9m02NzexYNbeOuZJ623Nz8dvd2jGqAIj+lKRI=";
> +    hash = "sha256-2nGy23US7qFxdVWi+19f5HgEJPEZofeIvQOqn3vPVdg=";

In the ZenNotes repo, it just downloads and installs a prebuilt binary, whereas here it builds from source. Hence the different hashes.
```suggestion
    hash = "sha256-pIEuZTcHtJHblzgCk8mSwpD38XqTFiffP730CDOOtGQ=";
```

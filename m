From: "SkamDart" <SkamDart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faiss: optional builds for C API and shared libraries
Date: Tue, 02 Dec 2025 18:37:15 +0000
Message-ID: <466688.rc2582397139@nixpkgs.nixlore.dev>
In-Reply-To: <466688.rc2577158931@nixpkgs.nixlore.dev>
References: <466688@nixpkgs.nixlore.dev> <466688.rc2577158931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466688#discussion_r2582397139
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
> @@ -3,11 +3,13 @@
> [...]
>    stdenv,
> +  capiSupport ? false,
>    cmake,
>    cudaPackages ? { },
>    cudaSupport ? config.cudaSupport,
>    pythonSupport ? true,
>    python3Packages,
> +  sharedLibrarySupport ? false,

I agree with your idea. From the user perspective, I was a bit surprised that by default it ships static libraries. Would you like me to implement this change?

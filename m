From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ty: 0.0.1-alpha.31 -> 0.0.1-alpha.32
Date: Sun, 07 Dec 2025 11:41:45 +0000
Message-ID: <468568.rc2596252211@nixpkgs.nixlore.dev>
In-Reply-To: <468568.patch.0a349b5ef2bc@nixpkgs.nixlore.dev>
References: <468568@nixpkgs.nixlore.dev> <468568.patch.0a349b5ef2bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468568#discussion_r2596252211
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
> @@ -56,6 +56,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--package=ty_test" # test framework tests
>    ];
>  
> +  checkFlags = [
> +    # Flaky:
> +    # called `Result::unwrap()` on an `Err` value: Os { code: 26, kind: ExecutableFileBusy, message: "Text file busy" }

💀

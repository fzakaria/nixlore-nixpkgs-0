From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.1.77 -> 0.1.86
Date: Wed, 21 Jan 2026 13:03:43 +0000
Message-ID: <482054.rc2712488980@nixpkgs.nixlore.dev>
In-Reply-To: <482054.rc2712360285@nixpkgs.nixlore.dev>
References: <482054@nixpkgs.nixlore.dev> <482054.rc2712360285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482054#discussion_r2712488980
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -8,57 +8,69 @@
> [...]
>    ];
>  
>    buildInputs = [
>      openssl
>    ];
>  
> +  env = {
> +    LIBCLANG_PATH = "${lib.getLib clang.cc}/lib";

Thank you, fixed!

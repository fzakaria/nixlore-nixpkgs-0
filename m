From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_112{,-bin}: init at 1.12.1
Date: Mon, 20 Oct 2025 16:14:24 +0000
Message-ID: <450240.rc2445484862@nixpkgs.nixlore.dev>
In-Reply-To: <450240.patch.7aa6e24987f1@nixpkgs.nixlore.dev>
References: <450240@nixpkgs.nixlore.dev> <450240.patch.7aa6e24987f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450240#discussion_r2445484862
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic-bin.nix b/pkgs/development/compilers/julia/generic-bin.nix
> @@ -17,7 +17,7 @@ let
>      "channels"
>      # Test flaky because of our RPATH patching
>      # https://github.com/NixOS/nixpkgs/pull/230965#issuecomment-1545336489
> -    "compiler/codegen"
> +    "Compiler/codegen"

Probably add a condition here so that the test is named `compiler/codegen` for Julia <=1.11?

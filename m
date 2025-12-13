From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: add bash completion
Date: Sat, 13 Dec 2025 15:58:42 +0000
Message-ID: <470244.rc2616383660@nixpkgs.nixlore.dev>
In-Reply-To: <470244.rc2616331255@nixpkgs.nixlore.dev>
References: <470244@nixpkgs.nixlore.dev> <470244.rc2616331255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470244#discussion_r2616383660
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -151,6 +153,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> 
>      mkdir -p $out/include
>      cp $src/include/llama.h $out/include/
> +
> +    installShellCompletion --cmd llama-server --bash <($out/bin/llama-server --completion-bash)
>    ''

ty for comment. I should keep in mind cross builds more. Nothing for for other shells. ZSH can make use of the bash one though

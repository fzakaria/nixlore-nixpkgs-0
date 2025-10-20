From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-auditable: 0.6.5 -> 0.7.1
Date: Mon, 20 Oct 2025 17:47:18 +0000
Message-ID: <445070.rc2445704139@nixpkgs.nixlore.dev>
In-Reply-To: <445070.rc2373202237@nixpkgs.nixlore.dev>
References: <445070@nixpkgs.nixlore.dev> <445070.rc2373202237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445070#discussion_r2445704139
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo-auditable.nix b/pkgs/development/compilers/rust/cargo-auditable.nix
> @@ -10,23 +10,25 @@
> [...]
> +      hash = "sha256-2dAlo+5rwzU2DxsbjBfri/lF6NFIvNeY7gx8we/5aQs=";
>      };
>  
>      checkFlags = [
>        # requires wasm32-unknown-unknown target
>        "--skip=test_wasm"
> +      "--skip=test_proc_macro"
> +      "--skip=test_self_hosting"

Updated the comment, to explain both, I think those are the failing reasons

From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add externalPath
Date: Sun, 02 Nov 2025 21:13:27 +0000
Message-ID: <447832.rc2485023303@nixpkgs.nixlore.dev>
In-Reply-To: <447832.rc2464942253@nixpkgs.nixlore.dev>
References: <447832@nixpkgs.nixlore.dev> <447832.rc2464942253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447832#discussion_r2485023303
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -31,6 +31,11 @@ merging is handled.
>  :   A path that is contained in the Nix store. This can be a top-level store
>      path like `pkgs.hello` or a descendant like `"${pkgs.hello}/bin/hello"`.
>  
> +`types.externalPath`
> +
> +:   A path that is not contained in the Nix store. Typical use cases are:
> +    secrets, password or any other external file.
> +

done

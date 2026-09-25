From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grist-core: init at 1.7.19
Date: Fri, 25 Sep 2026 10:53:12 +0000
Message-ID: <566754.rc4103813778@nixpkgs.nixlore.dev>
In-Reply-To: <566754.rc4102879535@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev> <566754.rc4102879535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754#discussion_r4103813778
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +      sandboxPath = lib.makeSearchPath "bin" ([ pythonEnv ] ++ sandboxEnv);
> +      sandboxLibPath = lib.makeLibraryPath ([ pythonEnv ] ++ sandboxEnv);
> +    };
> +
> +    strictDeps = true;
> +
> +    patches = [
> +      ./0001-nixos.patch

Can you check the description I put ?

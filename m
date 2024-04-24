From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Wed, 24 Apr 2024 20:08:50 +0000
Message-ID: <306159.rc1578463290@nixpkgs.nixlore.dev>
In-Reply-To: <306159.rc1575943481@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev> <306159.rc1575943481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#discussion_r1578463290
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +      runHook postInstall
> +    '';
> +
> +    cargoHash = "sha256-d/61hdyooYuqfOSTUcxVUJVhG98uexgPk7h6N1ptIgQ=";
> +
> +    buildInputs = [
> +      systemd
> +      libgcc

rust does use libgcc to unwind the stack.  at worst this is mildly redundant.

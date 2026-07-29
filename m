From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Wed, 29 Jul 2026 02:04:39 +0000
Message-ID: <544993.rc3670439494@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc3652619546@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc3652619546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3670439494
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide/default.nix b/pkgs/development/rocq-modules/rocqide/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    dune install --prefix $out ${pname}
> +    # Currently, the RocqIDE still uses the coqidetop
> +    ln -s ${rocqide-server}/bin/rocqidetop $out/bin/coqidetop

same response as in <https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3670325584>

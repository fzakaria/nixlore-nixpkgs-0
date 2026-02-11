From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n2-as-ninja: init
Date: Wed, 11 Feb 2026 09:57:37 +0000
Message-ID: <448640.rc2792366369@nixpkgs.nixlore.dev>
In-Reply-To: <448640.rc2620005038@nixpkgs.nixlore.dev>
References: <448640@nixpkgs.nixlore.dev> <448640.rc2620005038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448640#discussion_r2792366369
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n2/n2-as-ninja/package.nix b/pkgs/by-name/n2/n2-as-ninja/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +      # The code that produces the wrapper is in the Nixpkgs repo, and the
> +      # Nixpkgs repo is MIT Licensed.
> +      license = lib.licenses.mit;
> +      maintainers = with lib.maintainers; [ sandarukasa ];
> +    };
> +  }
> +  ''
> +    mkdir -p $out/bin/ && ln -s ${n2}/bin/${n2.meta.mainProgram} $out/bin/${mainProgram}

@SuperSandro2000 your suggestion was integrated. Care to take another look?

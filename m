From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.daft: init at 0.7.14
Date: Thu, 04 Jun 2026 22:37:31 +0000
Message-ID: <526355.rc3359286752@nixpkgs.nixlore.dev>
In-Reply-To: <526355.rc3358766800@nixpkgs.nixlore.dev>
References: <526355@nixpkgs.nixlore.dev> <526355.rc3358766800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526355#discussion_r3359286752
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daft/default.nix b/pkgs/development/python-modules/daft/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +              '';
> +            }
> +          )
> +        else
> +          fetchgit args;
> +    })
> +      {
> +        lockFile = ./Cargo.lock;

Whatever works, as long as we don't have to vendor thousands of lines.

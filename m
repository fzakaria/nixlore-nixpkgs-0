From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.daft: init at 0.7.14
Date: Sat, 06 Jun 2026 14:44:56 +0000
Message-ID: <526355.rc3367581221@nixpkgs.nixlore.dev>
In-Reply-To: <526355.rc3358766800@nixpkgs.nixlore.dev>
References: <526355@nixpkgs.nixlore.dev> <526355.rc3358766800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526355#discussion_r3367581221
X-GitHub-Login: DerDennisOP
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

This software is a vibecoded mess tbh, as i took a look into the codebase. If I knew earlier, I probably wouldn't have packaged it.
I think we give it two weeks, when not resolved, it's fair to say that this isn't software that one should use. As I also don't feel comfortable maintaining this.

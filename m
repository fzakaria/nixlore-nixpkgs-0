From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.maubot: migrate to pyproject
Date: Thu, 04 Jun 2026 22:34:41 +0000
Message-ID: <528120.rc3359277400@nixpkgs.nixlore.dev>
In-Reply-To: <528120.patch.7800fc57dee7@nixpkgs.nixlore.dev>
References: <528120@nixpkgs.nixlore.dev> <528120.patch.7800fc57dee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528120#discussion_r3359277400
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maubot/default.nix b/pkgs/development/python-modules/maubot/default.nix
> @@ -20,33 +20,37 @@ let
> [...]
>          '';
> 
>          # tests are pretty annoying to set up for this version, and these dependency overrides are already long enough
>          doCheck = false;
> -      };
> +      });
>      };
>    };

Please import `sqlalchemy_1_3`

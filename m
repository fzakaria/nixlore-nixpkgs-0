From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: use `getBin Agda` instead of `Agda.bin`
Date: Wed, 16 Jul 2025 16:32:32 +0000
Message-ID: <425820.rc2210923893@nixpkgs.nixlore.dev>
In-Reply-To: <425820.rc2210802226@nixpkgs.nixlore.dev>
References: <425820@nixpkgs.nixlore.dev> <425820.rc2210802226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425820#discussion_r2210923893
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -65,10 +65,10 @@ let
>        }
>        ''
>          mkdir -p $out/bin
> -        makeWrapper ${Agda.bin}/bin/agda $out/bin/agda \
> +        makeWrapper ${lib.getBin Agda}/bin/agda $out/bin/agda \

https://github.com/NixOS/nixpkgs/pull/425829

From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2-tls: fix build, unmark broken
Date: Wed, 03 Dec 2025 22:29:47 +0000
Message-ID: <467550.rc2586816862@nixpkgs.nixlore.dev>
In-Reply-To: <467550.rc2586405557@nixpkgs.nixlore.dev>
References: <467550@nixpkgs.nixlore.dev> <467550.rc2586405557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467550#discussion_r2586816862
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3032,6 +3032,13 @@ with haskellLib;
>      })
>    ] (doJailbreak super.http2-client);
>  
> +  # Needs tls >= 2.1.10
> +  http2-tls = super.http2-tls.override { tls = self.tls_2_1_12; };

done

From: "wrrrzr" <wrrrzr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/byedpi: init
Date: Fri, 08 Aug 2025 16:59:18 +0000
Message-ID: <431963.rc2263563902@nixpkgs.nixlore.dev>
In-Reply-To: <431963.rc2263100800@nixpkgs.nixlore.dev>
References: <431963@nixpkgs.nixlore.dev> <431963.rc2263100800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431963#discussion_r2263563902
X-GitHub-Login: wrrrzr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/byedpi.nix b/nixos/modules/services/networking/byedpi.nix
> @@ -0,0 +1,53 @@
> [...]
> +        [
> +          "--split 1"
> +          "--disorder 3+s"
> +          "--mod-http=h,d"
> +          "--auto=torst"
> +          "--tlsrec 1+s"
> +        ]
> +      '';

> well, this way they get passed as a single arg instead of two:
> 
> ```shell
> ciadpi '--tlsrec 1+s'
> # vs
> ciadpi --tlsrec 1+s
> ```

ok, i fix example

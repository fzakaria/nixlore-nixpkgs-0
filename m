From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: make RuntimeDirectory instanced
Date: Mon, 25 Aug 2025 21:36:15 +0000
Message-ID: <436857.rc2299193068@nixpkgs.nixlore.dev>
In-Reply-To: <436857.patch.e3ab7f3fa034@nixpkgs.nixlore.dev>
References: <436857@nixpkgs.nixlore.dev> <436857.patch.e3ab7f3fa034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436857#discussion_r2299193068
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -286,7 +286,7 @@ in
>                  ]
>                )
>              then
> -              "anubis"
> +              "anubis/%N"

related to previous changes:
```suggestion
              "anubis/${instanceName name}"
```

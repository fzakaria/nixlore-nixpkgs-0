From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lasuite-docs: admin improvements
Date: Tue, 05 May 2026 07:55:18 +0000
Message-ID: <482329.rc3186837183@nixpkgs.nixlore.dev>
In-Reply-To: <482329.rc3180100503@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev> <482329.rc3180100503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329#discussion_r3186837183
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -534,6 +545,10 @@ in
>            recommendedProxySettings = true;
>          };
>  
> +        locations."/static/admin" = {
> +          root = "${cfg.backendPackage}/share/static";
> +        };
> +

The location part is still wrong.

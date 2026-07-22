From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/oo7: module improvements
Date: Wed, 22 Jul 2026 01:54:28 +0000
Message-ID: <544377.rc3626865640@nixpkgs.nixlore.dev>
In-Reply-To: <544377.rc3626725513@nixpkgs.nixlore.dev>
References: <544377@nixpkgs.nixlore.dev> <544377.rc3626725513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544377#discussion_r3626865640
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/oo7.nix b/nixos/modules/services/desktops/oo7.nix
> @@ -25,11 +25,12 @@ in
> [...]
>        pam.services.login.oo7.enable = true;
> +      pam.services.passwd.oo7.enable = true;
>  
>        wrappers.oo7-daemon = {
>          owner = "root";
>          group = "root";
> -        capabilities = "cap_ipc_lock=ep";
> +        capabilities = "cap_ipc_lock=+ep";

well, that shouldn't be happening, are your packages up-to-date?

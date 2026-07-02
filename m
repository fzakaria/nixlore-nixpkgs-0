From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 02 Jul 2026 22:47:05 +0000
Message-ID: <527821.rc3516479422@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435526713@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435526713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3516479422
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iocaine.nix b/nixos/modules/services/networking/iocaine.nix
> @@ -0,0 +1,254 @@
> [...]
> +                  acc ++ [ "${name}=\"${value}\"" ]
> +                ) [ ] cfg.environment
> +              )
> +            );
> +          in
> +          [
> +            cfg.package
> +            envHash

to my understanding this ensures that the service will restart whenever its environment (set through the module) changes, is this already done by default?

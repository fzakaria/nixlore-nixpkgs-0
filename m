From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 23 Jul 2026 21:01:56 +0000
Message-ID: <527821.rc3641368340@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3639701568@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3639701568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3641368340
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iocaine.nix b/nixos/modules/services/networking/iocaine.nix
> @@ -0,0 +1,212 @@
> [...]
> +      example = literalExpression ''
> +        [
> +          "/etc/iocaine/iocaine.json"
> +          ./iocaine.json
> +        ]
> +      '';
> +    };
> +  };

addressed, removed `optExtraSettingsPaths` and just appended this list instead

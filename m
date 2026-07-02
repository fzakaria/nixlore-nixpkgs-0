From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 02 Jul 2026 23:41:35 +0000
Message-ID: <527821.rc3516638371@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435410473@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435410473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3516638371
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iocaine.nix b/nixos/tests/iocaine.nix
> @@ -0,0 +1,89 @@
> [...]
> +        enable = true;
> +      };
> +    };
> +
> +    iocaine_kdl = _: {
> +      services.iocaine = {
> +        enable = true;
> +        configPaths = [ "/etc/iocaine/config.kdl" ];

this is a test specifically for parsing the kdl config, not that a specific config works

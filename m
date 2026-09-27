From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Sun, 27 Sep 2026 14:11:23 +0000
Message-ID: <547171.rc4115647127@nixpkgs.nixlore.dev>
In-Reply-To: <547171.r5330618294@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.r5330618294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r4115647127
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/secrets/example/basic-config/default.nix b/nixos/modules/security/secrets/example/basic-config/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +        type = "multiline";
> +      };
> +
> +      files.greeting.deploy = false;
> +      generate =
> +        pkgs:
> +        pkgs.writeScript "gen-user" ''
> +          #!/bin/sh

https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-writeShellScript

```suggestion
        pkgs.writeShellScript "gen-user" ''
```

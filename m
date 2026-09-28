From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Mon, 28 Sep 2026 16:27:27 +0000
Message-ID: <547171.rc4124598089@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc4115647127@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc4115647127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r4124598089
X-GitHub-Login: prescientmoon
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

Oh, I for some reason thought that would bring in shellcheck and the like (looks like I was confusing it with `writeShellApplication`). Thanks!

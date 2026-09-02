From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] y509: init at 1.15.0
Date: Wed, 02 Sep 2026 15:46:25 +0000
Message-ID: <559182.rc3915942604@nixpkgs.nixlore.dev>
In-Reply-To: <559182.patch.7683b148cf2e@nixpkgs.nixlore.dev>
References: <559182@nixpkgs.nixlore.dev> <559182.patch.7683b148cf2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559182#discussion_r3915942604
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/y5/y509/package.nix b/pkgs/by-name/y5/y509/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      from PEM/DER files, from stdin, or from a live server, including behind
> +      STARTTLS. The validate subcommand exits non-zero on anything a TLS client
> +      would reject, with optional JSON output for CI.
> +    '';
> +    homepage = "https://github.com/kanywst/y509";
> +    changelog = "https://github.com/kanywst/y509/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    maintainers = [ ];

it is required for all new packages to have a maintainer. please, add yourself as a maintainer or find a willing adopter.

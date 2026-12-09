From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keeper-commander: init at 18.1.12
Date: Wed, 09 Dec 2026 15:37:53 +0000
Message-ID: <599253.rc4859118543@nixpkgs.nixlore.dev>
In-Reply-To: <599253.patch.a0e1a90d3e13@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev> <599253.patch.a0e1a90d3e13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253#discussion_r4859118543
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-LocalAuthentication/default.nix b/pkgs/development/python-modules/pyobjc-framework-LocalAuthentication/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  meta = {
> +    description = "PyObjC wrappers for the LocalAuthentication framework on macOS";
> +    homepage = "https://github.com/ronaldoussoren/pyobjc/tree/main/pyobjc-framework-LocalAuthentication";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.darwin;
> +    maintainers = with lib.maintainers; [ delafthi ];
> +  };
> +})

please add a `changelog`

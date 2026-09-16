From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilihud: init at 0.7.1
Date: Wed, 16 Sep 2026 07:58:40 +0000
Message-ID: <558704.rc4023762178@nixpkgs.nixlore.dev>
In-Reply-To: <558704.rc4022997033@nixpkgs.nixlore.dev>
References: <558704@nixpkgs.nixlore.dev> <558704.rc4022997033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558704#discussion_r4023762178
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilihud/package.nix b/pkgs/by-name/bi/bilihud/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +        from bilihud.platform.layer_shell import load_layer_shell_bridge; \
> +        bridge, error = load_layer_shell_bridge(Path(bilihud.__file__).parent); \
> +        assert bridge is not None, error"
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  strictDeps = true;

Right, it's already the default for Python packages — dropped it.

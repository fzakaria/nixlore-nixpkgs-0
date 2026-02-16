From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.requests-hardened: init at 1.2.0
Date: Mon, 16 Feb 2026 19:16:58 +0000
Message-ID: <490605.rc2813764076@nixpkgs.nixlore.dev>
In-Reply-To: <490605.patch.b10e3bac24af@nixpkgs.nixlore.dev>
References: <490605@nixpkgs.nixlore.dev> <490605.patch.b10e3bac24af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490605#discussion_r2813764076
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-hardened/default.nix b/pkgs/development/python-modules/requests-hardened/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeCheckInputs = [
> +    pproxy
> +    pytest-socket
> +    pysocks
> +    trustme
> +    pytestCheckHook
> +  ];
> +

can you add a pythonImportsCheck?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satochip-utils: init at 0.4.1
Date: Wed, 28 Oct 2026 17:25:24 +0000
Message-ID: <559720.rc4403865764@nixpkgs.nixlore.dev>
In-Reply-To: <559720.patch.701b5c0d1079@nixpkgs.nixlore.dev>
References: <559720@nixpkgs.nixlore.dev> <559720.patch.701b5c0d1079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559720#discussion_r4403865764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysatochip/default.nix b/pkgs/development/python-modules/pysatochip/default.nix
> @@ -5,30 +5,51 @@
> [...]
> +  ];
> +
> +  enabledTestPaths = [
> +    "tests"
> +  ];
> +
> +  disabledTestPaths = [
> +    # Requires extra dependencies (nostr, click) for CLI

We have click

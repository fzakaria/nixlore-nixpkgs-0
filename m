From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numr: init at 0.1.7
Date: Sun, 30 Nov 2025 18:29:17 +0000
Message-ID: <466514.rc2574465546@nixpkgs.nixlore.dev>
In-Reply-To: <466514.patch.abad9263d870@nixpkgs.nixlore.dev>
References: <466514@nixpkgs.nixlore.dev> <466514.patch.abad9263d870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466514#discussion_r2574465546
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numr/package.nix b/pkgs/by-name/nu/numr/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    openssl
> +  ];
> +
> +  meta = with lib; {

remove with lib; as it increases eval times

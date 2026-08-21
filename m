From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windscribe: init at 2.23.12
Date: Fri, 21 Aug 2026 11:31:16 +0000
Message-ID: <507477.rc3829829720@nixpkgs.nixlore.dev>
In-Reply-To: <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev> <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477#discussion_r3829829720
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windscribe/package.nix b/pkgs/by-name/wi/windscribe/package.nix
> @@ -0,0 +1,217 @@
> [...]
> +      hash = "sha256-ZpO9BT9xXMXiqGtSrgx7ghTyiDsLUhq7PpgGw8be4Ak=";
> +    };
> +  };
> +  source =
> +    sources.${stdenv.hostPlatform.system}
> +      or (throw "windscribe: unsupported system ${stdenv.hostPlatform.system}");
> +in
> +stdenv.mkDerivation rec {

Please migrate onto `finalAttrs`

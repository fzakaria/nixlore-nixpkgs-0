From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] holesail: init at 1.10.1
Date: Sun, 10 Aug 2025 09:58:02 +0000
Message-ID: <432474.rc2265210376@nixpkgs.nixlore.dev>
In-Reply-To: <432474.patch.4558d071c021@nixpkgs.nixlore.dev>
References: <432474@nixpkgs.nixlore.dev> <432474.patch.4558d071c021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432474#discussion_r2265210376
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holesail/package.nix b/pkgs/by-name/ho/holesail/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-eANDS4Avu6or+1XXRmM+rceZzjKchhoc5nbv1grpvwE=";
> +  };
> +
> +  npmDepsHash = "sha256-TKxm8WdsJ6fbs8WBAN7yxNQoJ43fTQghD0KYGxRRd50=";
> +
> +  dontNpmBuild = true;
> +
> +  meta = with lib; {

Nit: Using `with lib;` in a large attrset is generally discouraged since it's ambiguity and leads to potential name collisions

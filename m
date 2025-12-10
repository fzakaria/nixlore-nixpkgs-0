From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "maintainers: drop edwtjo"
Date: Wed, 10 Dec 2025 08:54:11 +0000
Message-ID: <469425.rc2605752555@nixpkgs.nixlore.dev>
In-Reply-To: <469425.patch.7d1bb2cb0fba@nixpkgs.nixlore.dev>
References: <469425@nixpkgs.nixlore.dev> <469425.patch.7d1bb2cb0fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469425#discussion_r2605752555
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i2/i2pd/package.nix b/pkgs/by-name/i2/i2pd/package.nix
> @@ -53,6 +53,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://i2pd.website";
>      description = "Minimal I2P router written in C++";
>      license = licenses.bsd3;
> +    maintainers = with maintainers; [ edwtjo ];

optional:

Compared to all the other packages, `i2pd` did have quite a few PRs over time, but it was hard for you to react to them, too.

I suggest to drop maintainership of this as well - it will already be hard enough for you to keep up with the notifications going forward.

(and yes - reacting to r-ryantm PRs / auto-updates is *also* expected)

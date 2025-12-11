From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "maintainers: drop edwtjo"
Date: Thu, 11 Dec 2025 19:05:39 +0000
Message-ID: <469425.rc2611747808@nixpkgs.nixlore.dev>
In-Reply-To: <469425.rc2605752555@nixpkgs.nixlore.dev>
References: <469425@nixpkgs.nixlore.dev> <469425.rc2605752555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469425#discussion_r2611747808
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i2/i2pd/package.nix b/pkgs/by-name/i2/i2pd/package.nix
> @@ -53,6 +53,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://i2pd.website";
>      description = "Minimal I2P router written in C++";
>      license = licenses.bsd3;
> +    maintainers = with maintainers; [ edwtjo ];

I would like to try keeping `i2pd` to see the effect on ping traffic and how well I am able to fulfill duties.

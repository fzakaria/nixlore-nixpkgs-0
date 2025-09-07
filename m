From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krename: re-init at 5.0.60
Date: Sun, 07 Sep 2025 18:35:29 +0000
Message-ID: <440935.rc2328797771@nixpkgs.nixlore.dev>
In-Reply-To: <440935.rc2328755768@nixpkgs.nixlore.dev>
References: <440935@nixpkgs.nixlore.dev> <440935.rc2328755768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440935#discussion_r2328797771
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krename/package.nix b/pkgs/by-name/kr/krename/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    rev = "5ad5f5a1f0a1c7573fa1b872a1472dec96fe0dd7";
> +    hash = "sha256-fGNiIGGq10F71wh37aKDB7Q3fCxSXqttg/176LH3nVM=";
> +  };
> +
> +  buildInputs = with kdePackages; [
> +    exiv2
> +    podofo

Ah, it was an optional package and thus the build didn't fail. Fixed.

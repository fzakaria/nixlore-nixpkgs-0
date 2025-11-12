From: "examosa" <examosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Wed, 12 Nov 2025 19:49:53 +0000
Message-ID: <450469.rc2519590219@nixpkgs.nixlore.dev>
In-Reply-To: <450469.rc2512232317@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.rc2512232317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r2519590219
X-GitHub-Login: examosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "sjmulder";
> +    repo = "within";
> +    tag = finalAttrs.version;
> +    hash = "sha256-UyOgEe07K1LW5IbB7ngxelp+9Njq/NPPkWw3sxAQyVY=";
> +  };
> +

Sounds good to me: [0e98534](https://github.com/NixOS/nixpkgs/pull/450469/commits/0e98534067602089b54e8f4f67a68f9d2b46596a)

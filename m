From: "jordan-bravo" <jordan-bravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdress: init at 0.5.2
Date: Wed, 23 Jul 2025 12:45:22 +0000
Message-ID: <426511.rc2225483401@nixpkgs.nixlore.dev>
In-Reply-To: <426511.rc2224152775@nixpkgs.nixlore.dev>
References: <426511@nixpkgs.nixlore.dev> <426511.rc2224152775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426511#discussion_r2225483401
X-GitHub-Login: jordan-bravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdress/package.nix b/pkgs/by-name/ru/rustdress/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "rustdress";
> +  version = "0.5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "niteshbalusu11";
> +    repo = pname;

Requested changes applied.

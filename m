From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gati: init at 0.8.0
Date: Mon, 16 Mar 2026 23:25:53 +0000
Message-ID: <499145.rc2943537829@nixpkgs.nixlore.dev>
In-Reply-To: <499145.patch.d76232072893@nixpkgs.nixlore.dev>
References: <499145@nixpkgs.nixlore.dev> <499145.patch.d76232072893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499145#discussion_r2943537829
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gati/package.nix b/pkgs/by-name/ga/gati/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +    cmake
> +  ];
> +
> +  buildInputs = [ oniguruma ];
> +
> +  RUSTONIG_SYSTEM_LIBONIG = 1;

```suggestion
  env.RUSTONIG_SYSTEM_LIBONIG = 1;
```

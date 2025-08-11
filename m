From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyoprf: init at 0.7.1
Date: Mon, 11 Aug 2025 21:43:20 +0000
Message-ID: <432855.rc2268089108@nixpkgs.nixlore.dev>
In-Reply-To: <432855.r3107877506@nixpkgs.nixlore.dev>
References: <432855@nixpkgs.nixlore.dev> <432855.r3107877506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432855#discussion_r2268089108
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liboprf/package.nix b/pkgs/by-name/li/liboprf/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ pkgconf ];
> +
> +  buildInputs = [ libsodium ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

```suggestion
  makeFlags = [ "PREFIX=${placeholder "$out"}" ];
```

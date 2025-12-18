From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jan: 0.6.10 -> 0.7.5
Date: Thu, 18 Dec 2025 22:18:24 +0000
Message-ID: <472180.rc2632823522@nixpkgs.nixlore.dev>
In-Reply-To: <472180.patch.22b31cdebd92@nixpkgs.nixlore.dev>
References: <472180@nixpkgs.nixlore.dev> <472180.patch.22b31cdebd92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472180#discussion_r2632823522
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
> @@ -2,33 +2,91 @@
> [...]
> +
> +    sourceRoot = "${appname}.app";
> +    nativeBuildInputs = [
> +      makeWrapper
> +    ];
> +
> +    installPhase = ''
> +      runHook preInstall

```suggestion
      runHook preInstall

```

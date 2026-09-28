From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-bundle: 0.9.0 -> 0.12.0
Date: Mon, 28 Sep 2026 22:54:12 +0000
Message-ID: <567563.rc4127797491@nixpkgs.nixlore.dev>
In-Reply-To: <567563.patch.ea2e2b146a72@nixpkgs.nixlore.dev>
References: <567563@nixpkgs.nixlore.dev> <567563.patch.ea2e2b146a72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567563#discussion_r4127797491
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
> @@ -1,50 +1,48 @@
> [...]
> +  version = "0.12.0";
>  
> -  src = fetchFromGitHub {
> -    owner = "burtonageo";
> -    repo = "cargo-bundle";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-8Ulah5NtjQh5dIB/nhTrDstnaub4LS9iH33E1iv1JpY=";
> +  __structuredAttrs = true;

May also be  worth enabling `strictDeps`

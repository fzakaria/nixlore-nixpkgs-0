From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jax: 0.11.0 -> 0.11.1
Date: Fri, 21 Aug 2026 15:53:28 +0000
Message-ID: <553714.rc3831693692@nixpkgs.nixlore.dev>
In-Reply-To: <553714.patch.c9a9c76fa741@nixpkgs.nixlore.dev>
References: <553714@nixpkgs.nixlore.dev> <553714.patch.c9a9c76fa741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553714#discussion_r3831693692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
> @@ -120,7 +119,11 @@ buildPythonPackage {
>      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ natsukium ];
> -    platforms = lib.platforms.linux;
> +    # Keep in sync with `srcs` above

same

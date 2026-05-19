From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add darwin support
Date: Tue, 19 May 2026 03:32:06 +0000
Message-ID: <519802.rc3263482969@nixpkgs.nixlore.dev>
In-Reply-To: <519802.patch.3f09f048f14d@nixpkgs.nixlore.dev>
References: <519802@nixpkgs.nixlore.dev> <519802.patch.3f09f048f14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519802#discussion_r3263482969
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -181,8 +195,17 @@ stdenv.mkDerivation (finalAttrs: {
>      "MakeDocumentation=false"
>    ];
>  
> +  env.LDFLAGS = lib.concatStringsSep " " (
> +    lib.optionals stdenv.hostPlatform.isDarwin [
> +      "-lblas"

Sorry I wasn't around to look at this earlier. What was the issue adding this line resolves?

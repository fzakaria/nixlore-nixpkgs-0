From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: 1.23.0 -> 1.25.0
Date: Fri, 18 Sep 2026 03:16:12 +0000
Message-ID: <564210.rc4043502110@nixpkgs.nixlore.dev>
In-Reply-To: <564210.patch.13c22b40ddcc@nixpkgs.nixlore.dev>
References: <564210@nixpkgs.nixlore.dev> <564210.patch.13c22b40ddcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564210#discussion_r4043502110
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailspring/package.nix b/pkgs/by-name/ma/mailspring/package.nix
> @@ -163,6 +163,13 @@ buildNpmPackage (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  passthru = {
> +    inherit mailspring-app;

Would it be better if the definition is moved here directly?

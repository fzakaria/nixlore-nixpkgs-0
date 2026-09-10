From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Thu, 10 Sep 2026 13:48:54 +0000
Message-ID: <561044.rc3979748110@nixpkgs.nixlore.dev>
In-Reply-To: <561044.patch.f3d5c42ec7dc@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev> <561044.patch.f3d5c42ec7dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044#discussion_r3979748110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
> @@ -36,22 +39,50 @@ let
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +      cp image.binpb $out
> +      runHook postInstall
> +    '';
> +
> +    outputHashMode = "flat";
> +    outputHashAlgo = "sha256";

```suggestion
    outputHashMode = "flat";
```

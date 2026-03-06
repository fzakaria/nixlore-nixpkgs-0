From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyauth: init at 5.0.1
Date: Fri, 06 Mar 2026 15:20:33 +0000
Message-ID: <476356.rc2896361286@nixpkgs.nixlore.dev>
In-Reply-To: <476356.patch.82f035f07779@nixpkgs.nixlore.dev>
References: <476356@nixpkgs.nixlore.dev> <476356.patch.82f035f07779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476356#discussion_r2896361286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyauth/package.nix b/pkgs/by-name/ti/tinyauth/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +      mkdir -p $out/dist
> +      cp -r dist $out
> +
> +      runHook postInstall
> +    '';
> +
> +    outputHashAlgo = "sha256";

```suggestion
```
This is redundant with the SRI hash below

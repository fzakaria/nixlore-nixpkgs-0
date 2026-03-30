From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Mon, 30 Mar 2026 01:43:57 +0000
Message-ID: <498942.rc3007144301@nixpkgs.nixlore.dev>
In-Reply-To: <498942.patch.a469aa29b0e2@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.patch.a469aa29b0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r3007144301
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shelfmark-frontend/package.nix b/pkgs/by-name/sh/shelfmark-frontend/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    runHook preInstall
> +    cp -r dist $out
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Shelfmark frontend";
> +    homepage = "https://github.com/calibrain/shelfmark/tree/${finalAttrs.src.tag}/src/frontend";

```suggestion
    homepage = "https://github.com/calibrain/shelfmark/tree/main/src/frontend";
```

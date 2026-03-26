From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Thu, 26 Mar 2026 22:03:05 +0000
Message-ID: <498942.rc2997896704@nixpkgs.nixlore.dev>
In-Reply-To: <498942.patch.a469aa29b0e2@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.patch.a469aa29b0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r2997896704
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shelfmark-frontend/package.nix b/pkgs/by-name/sh/shelfmark-frontend/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Shelfmark frontend";
> +    homepage = "https://github.com/calibrain/shelfmark";
> +    changelog = "https://github.com/calibrain/shelfmark/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.jamiemagee ];

```suggestion
    inherit (shelfmark.meta) changelog license maintainers;
```

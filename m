From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Tue, 28 Apr 2026 23:17:22 +0000
Message-ID: <511735.rc3157772544@nixpkgs.nixlore.dev>
In-Reply-To: <511735.patch.b995a29258e0@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev> <511735.patch.b995a29258e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#discussion_r3157772544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-desktop/package.nix b/pkgs/by-name/go/goose-desktop/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +    test -f ${finalAttrs.finalPackage}/share/icons/hicolor/scalable/apps/goose-desktop.svg
> +    touch "$out"
> +  '';
> +
> +  meta = {
> +    description = "Desktop client for Goose";
> +    homepage = "https://github.com/aaif-goose/goose";
> +    changelog = "https://github.com/aaif-goose/goose/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/aaif-goose/goose/releases/tag/${finalAttrs.src.tag}";
```

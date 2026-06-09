From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlyre: init at 0.9.0
Date: Tue, 09 Jun 2026 07:58:21 +0000
Message-ID: <527886.rc3378843103@nixpkgs.nixlore.dev>
In-Reply-To: <527886.patch.116e5bbb44f5@nixpkgs.nixlore.dev>
References: <527886@nixpkgs.nixlore.dev> <527886.patch.116e5bbb44f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527886#discussion_r3378843103
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/texlyre/package.nix b/pkgs/by-name/te/texlyre/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    # put core assets in place
> +    mkdir -p public/core/drawio-embed
> +    cp -r ${finalAttrs.passthru.drawioEmbed}/drawio-embed/* public/core/drawio-embed/
> +    mkdir -p public/core/busytex
> +    cp -r ${finalAttrs.passthru.busytexAssets}/* public/core/busytex/
> +
> +    # run setup-assets to copy cmaps, fonts, detypify, typst assets
> +    node scripts/setup-assets.cjs

```suggestion
    npm run predev
```

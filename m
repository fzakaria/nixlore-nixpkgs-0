From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-rss-feed: allow to override build features
Date: Tue, 11 Aug 2026 06:18:41 +0000
Message-ID: <551187.rc3755665549@nixpkgs.nixlore.dev>
In-Reply-To: <551187.patch.d60040c2b089@nixpkgs.nixlore.dev>
References: <551187@nixpkgs.nixlore.dev> <551187.patch.d60040c2b089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551187#discussion_r3755665549
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-rss-feed/package.nix b/pkgs/by-name/md/mdbook-rss-feed/package.nix
> @@ -19,6 +20,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-UkoNcwEq2Ga3PEF04Xly++VdBekdCBKSHggIGXjTMXU=";
>  
> +  buildFeatures = buildFeatures;

```suggestion
  inherit buildFeatures;
```

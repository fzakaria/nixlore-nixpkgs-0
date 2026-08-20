From: "cloudglides" <cloudglides@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lookout: init at 0.3.11
Date: Thu, 20 Aug 2026 14:18:49 +0000
Message-ID: <553214.rc3822381596@nixpkgs.nixlore.dev>
In-Reply-To: <553214.rc3822327287@nixpkgs.nixlore.dev>
References: <553214@nixpkgs.nixlore.dev> <553214.rc3822327287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553214#discussion_r3822381596
X-GitHub-Login: cloudglides
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lookout/package.nix b/pkgs/by-name/lo/lookout/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  wrapGAppsHook4,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "lookout";
> +  version = "0.3.10";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

heya, i had it while i was messing around with the options. should i remove it?

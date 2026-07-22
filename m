From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Wed, 22 Jul 2026 21:11:19 +0000
Message-ID: <504588.rc3633833335@nixpkgs.nixlore.dev>
In-Reply-To: <504588.patch.c929ad77b83c@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev> <504588.patch.c929ad77b83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#discussion_r3633833335
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasane/package.nix b/pkgs/by-name/ka/kasane/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  freetype,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  __structuredAttrs = true;
> +
> +  pname = "kasane";
> +  version = "0.6.0";

The latest version is 0.7. LGTM otherwise

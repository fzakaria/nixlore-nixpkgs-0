From: "abus-sh" <abus-sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cogfly: init at 1.2.5
Date: Thu, 01 Oct 2026 23:42:19 +0000
Message-ID: <560694.rc4161579467@nixpkgs.nixlore.dev>
In-Reply-To: <560694.rc4160180918@nixpkgs.nixlore.dev>
References: <560694@nixpkgs.nixlore.dev> <560694.rc4160180918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560694#discussion_r4161579467
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cogfly/package.nix b/pkgs/by-name/co/cogfly/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  mitmCache = pkgs.gradle.fetchDeps {
> +    pkg = finalAttrs.finalPackage;
> +    data = ./deps.json;
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +  __darwinAllowLocalNetworking = true;

Done! Thanks for catching that.

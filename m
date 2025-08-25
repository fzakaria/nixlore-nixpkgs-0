From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix links in module documentation
Date: Mon, 25 Aug 2025 17:53:35 +0000
Message-ID: <436820.rc2298740256@nixpkgs.nixlore.dev>
In-Reply-To: <436820.patch.970dcca69c93@nixpkgs.nixlore.dev>
References: <436820@nixpkgs.nixlore.dev> <436820.patch.970dcca69c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436820#discussion_r2298740256
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/prefect.nix b/nixos/modules/services/scheduling/prefect.nix
> @@ -123,7 +123,7 @@ in
>      baseUrl = lib.mkOption {
>        type = nullOr str;
>        default = null;
> -      description = "external url when served by a reverse proxy, e.g. https://example.com/prefect";
> +      description = "external url when served by a reverse proxy, e.g. `https://example.com/prefect`";

This is different from all the others, but LGTM.

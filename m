From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] packages-config.nix: move custom filter of attrsets into top-level
Date: Wed, 28 Jan 2026 10:27:53 +0000
Message-ID: <481627.rc2735970429@nixpkgs.nixlore.dev>
In-Reply-To: <481627.rc2718434383@nixpkgs.nixlore.dev>
References: <481627@nixpkgs.nixlore.dev> <481627.rc2718434383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481627#discussion_r2735970429
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -2216,6 +2216,49 @@ rec {
> [...]
> +    :::
> +  */
> +  recurseIntoAttrsRelease =
> +    attrs:
> +    attrs
> +    // {
> +      recurseForDerivations = false;
> +      recurseForRelease = true;

Love it, thank you!

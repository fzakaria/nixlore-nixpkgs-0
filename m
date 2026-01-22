From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] packages-config.nix: move custom filter of attrsets into top-level
Date: Thu, 22 Jan 2026 20:31:46 +0000
Message-ID: <481627.rc2718531587@nixpkgs.nixlore.dev>
In-Reply-To: <481627.rc2718434383@nixpkgs.nixlore.dev>
References: <481627@nixpkgs.nixlore.dev> <481627.rc2718434383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481627#discussion_r2718531587
X-GitHub-Login: jopejoe1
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

That sounds interesting; I will take a look at implementing that instead of my current approach.

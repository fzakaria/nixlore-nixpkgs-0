From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdb: rename from scowl, 2020.12.07 -> 2026.02.25
Date: Fri, 27 Nov 2026 10:49:41 +0000
Message-ID: <585467.rc4718457287@nixpkgs.nixlore.dev>
In-Reply-To: <585467.patch.3a42198914d9@nixpkgs.nixlore.dev>
References: <585467@nixpkgs.nixlore.dev> <585467.patch.3a42198914d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467#discussion_r4718457287
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esdb/package.nix b/pkgs/by-name/es/esdb/package.nix
> @@ -12,8 +12,10 @@
> [...]
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  pname = "scowl";
> -  version = "2020.12.07";
> +  pname = "esdb";
> +  version = "2026.02.25";
> +  __structuredAttrs = true;
> +  strictDeps = true;

I'd prefer this change in a separate commit. I don't think it's a big deal, but it'll make `git bisect` and similar that bit easier if it turns out these cause problems for someone downstream.

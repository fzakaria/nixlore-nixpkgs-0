From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchutils: 0.1.0-unstable-2021-03-16 -> 0.1.0-unstable-2025-06-23 (and fix version scheme)
Date: Sun, 26 Jul 2026 00:54:34 +0000
Message-ID: <541898.rc3651391455@nixpkgs.nixlore.dev>
In-Reply-To: <541898.patch.0032027b136e@nixpkgs.nixlore.dev>
References: <541898@nixpkgs.nixlore.dev> <541898.patch.0032027b136e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541898#discussion_r3651391455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fetchutils/package.nix b/pkgs/by-name/fe/fetchutils/package.nix
> @@ -6,13 +6,13 @@
> [...]
>    pname = "fetchutils";
> -  version = "unstable-2021-03-16";
> +  version = "0.1.0-unstable-2021-03-16";
>  
>    src = fetchFromGitHub {
>      owner = "kiedtl";
> -    repo = "fetchutils";
> +    repo = finalAttrs.pname;

We do not want to use pname like this anymore

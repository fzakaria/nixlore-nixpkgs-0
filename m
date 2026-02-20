From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update gomuks-web (0.2025.11-unstable-2025-11-01 -> 0.2602.0)
Date: Fri, 20 Feb 2026 21:54:22 +0000
Message-ID: <492524.rc2835242977@nixpkgs.nixlore.dev>
In-Reply-To: <492524.patch.4440d8c9d232@nixpkgs.nixlore.dev>
References: <492524@nixpkgs.nixlore.dev> <492524.patch.4440d8c9d232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492524#discussion_r2835242977
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
> @@ -6,57 +6,73 @@
> [...]
>    let
> -    ver = "0.2025.11";
> -    revDate = "2025-11-01";
> -    rev = "be0d4487871c196d0c47bb1b6ac7ce9252d424de";
> -    srcHash = "sha256-x7M7d8obnt8mpH1ZRev8c39PE5ZlgssgusGvrLaF/vg=";
> -    vendorHash = "sha256-TDvTZ0n324pNPAPMZMhWq0LdDUqFrzBXNVNdfMlxqeQ=";
> -    npmDepsHash = "sha256-4Ir4uq9Hg6Hwj21P/H7xWdVPzYrDrXiouEtjnLJj4Ko=";
> +    rev = "5b3942a75ccf3dcf244d0e7e5f8e02896b86bbda";

Why not use the tag `v0.2602.0 `? It seems to point to the release.
Also just move this to the source block since it's the only place where it's used.

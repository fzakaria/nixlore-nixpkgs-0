From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpgate: fix web UI build
Date: Thu, 01 Jan 2026 03:09:38 +0000
Message-ID: <475768.rc2656058557@nixpkgs.nixlore.dev>
In-Reply-To: <475768.patch.ced0cd7083d0@nixpkgs.nixlore.dev>
References: <475768@nixpkgs.nixlore.dev> <475768.patch.ced0cd7083d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475768#discussion_r2656058557
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
> @@ -21,6 +21,7 @@ rustPlatform.buildRustPackage (
>        patches = [ ./web-ui-package-json.patch ];
>  
>        npmDepsHash = "sha256-jgsNF93DkEVgPGzdi192HKoSHPYhdrtog28jZvOLK6E=";
> +      npmFlags = [ "--legacy-peer-deps" ];

Document reason

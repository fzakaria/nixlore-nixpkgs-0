From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.chromadb: 1.0.12 -> 1.0.20
Date: Fri, 22 Aug 2025 22:03:51 +0000
Message-ID: <435763.rc2294828973@nixpkgs.nixlore.dev>
In-Reply-To: <435763.patch.b887ca4634f7@nixpkgs.nixlore.dev>
References: <435763@nixpkgs.nixlore.dev> <435763.patch.b887ca4634f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435763#discussion_r2294828973
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -11,8 +11,8 @@
>    protobuf,
>    rustc,
>    rustPlatform,
> -  pkgs, # zstd hidden by python3Packages.zstd
>    openssl,
> +  zstd-c,

Why is this better than the previous way? (genuine question)

From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to `pkgs/by-name`
Date: Mon, 12 Jan 2026 20:29:29 +0000
Message-ID: <479415.rc2683811835@nixpkgs.nixlore.dev>
In-Reply-To: <479415.patch.ff9c1e95f379@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev> <479415.patch.ff9c1e95f379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415#discussion_r2683811835
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -465,6 +465,8 @@ mapAliases {
>    clima = throw "'clima' has been removed, as it has been unmaintained upstream since December 2024, use glow instead"; # Added 2026-01-01
>    clipbuzz = throw "clipbuzz has been removed, as it does not build with supported Zig versions"; # Added 2025-08-09
>    cloudlogoffline = throw "cloudlogoffline has been removed"; # Added 2025-05-18
> +  clucene_core = clucene-core; # Added 2026-01-12
> +  clucene_core_2 = clucene-core_2; # Added 2026-01-12

Should this be a `warnAlias`?

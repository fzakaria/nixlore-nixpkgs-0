From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation: remove due to lack of viable upstream
Date: Sun, 03 Aug 2025 04:41:57 +0000
Message-ID: <430501.rc2249521098@nixpkgs.nixlore.dev>
In-Reply-To: <430501.patch.4ffa30a0f02f@nixpkgs.nixlore.dev>
References: <430501@nixpkgs.nixlore.dev> <430501.patch.4ffa30a0f02f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430501#discussion_r2249521098
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -588,6 +588,8 @@ mapAliases {
>    dtv-scan-tables_linuxtv = dtv-scan-tables; # Added 2023-03-03
>    dtv-scan-tables_tvheadend = dtv-scan-tables; # Added 2023-03-03
>    du-dust = dust; # Added 2024-01-19
> +  duckstation = throw "'duckstation' has been removed due to being unmaintained";
> +  duckstation-bin = throw "'duckstation-bin' has been removed due to being unmaintained";

forgot the dates

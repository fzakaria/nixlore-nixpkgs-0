From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sieve-editor-gui: add darwin support, 0.6.1-unstable-{2024-01-06 -> 2025-03-12}
Date: Sun, 31 Aug 2025 14:54:17 +0000
Message-ID: <426349.rc2312501902@nixpkgs.nixlore.dev>
In-Reply-To: <426349.patch.44cd52cc3144@nixpkgs.nixlore.dev>
References: <426349@nixpkgs.nixlore.dev> <426349.patch.44cd52cc3144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426349#discussion_r2312501902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
> @@ -1,42 +1,71 @@
>  {
>    lib,
> +  stdenvNoCC,

It is safe to use stdenv here and makes no difference. If ever stdenv is added, not both should exist.

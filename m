From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyproxy: fix CVE-2026-54387, CVE-2026-54388 and CVE-2026-55202
Date: Sat, 01 Aug 2026 11:38:54 +0000
Message-ID: <547647.rc3695532348@nixpkgs.nixlore.dev>
In-Reply-To: <547647.patch.4d53f69eb768@nixpkgs.nixlore.dev>
References: <547647@nixpkgs.nixlore.dev> <547647.patch.4d53f69eb768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547647#discussion_r3695532348
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyproxy/package.nix b/pkgs/by-name/ti/tinyproxy/package.nix
> @@ -27,6 +27,22 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/tinyproxy/tinyproxy/commit/879bf844abffa0bf5fae6aff0c73179024dd9f98.patch";
>        hash = "sha256-Nav3nXyxdoM/tIvfyPJHEYEjAtrRrJlvkMXzsQCZan4=";
>      })
> +    # Remove when updating to the first upstream release containing these fixes.
> +    (fetchpatch2 {
> +      name = "CVE-2026-54387.patch";
> +      url = "https://github.com/tinyproxy/tinyproxy/commit/ff45d3bf0e61d0f8ed97ab379d3047f04eb67521.patch";

https://github.com/tinyproxy/tinyproxy/commit/623bfc093df009296f0b85d40bc677ef9d5c09bb

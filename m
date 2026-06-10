From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.curl-cffi: 0.14.0 -> 0.15.0
Date: Wed, 10 Jun 2026 13:22:31 +0000
Message-ID: <528539.rc3388643074@nixpkgs.nixlore.dev>
In-Reply-To: <528539.rc3382067805@nixpkgs.nixlore.dev>
References: <528539@nixpkgs.nixlore.dev> <528539.rc3382067805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528539#discussion_r3388643074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -27,19 +27,22 @@
> [...]
> -python3Packages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "yt-dlp";
>    # The websites yt-dlp deals with are a very moving target. That means that
>    # downloads break constantly. Because of that, updates should always be backported
>    # to the latest stable release.
> -  version = "2026.03.17";
> +  version = "2026.03.07-unstable-2026.05.03";

haha, just happened today #530144

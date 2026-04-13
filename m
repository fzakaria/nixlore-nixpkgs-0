From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rapid-photo-downloader: 0.9.36 -> 0.9.37
Date: Mon, 13 Apr 2026 17:31:00 +0000
Message-ID: <502798.rc3074717275@nixpkgs.nixlore.dev>
In-Reply-To: <502798.rc3072739197@nixpkgs.nixlore.dev>
References: <502798@nixpkgs.nixlore.dev> <502798.rc3072739197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502798#discussion_r3074717275
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapid-photo-downloader/package.nix b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
> @@ -124,7 +112,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>  
>    passthru.updateScript = gitUpdater {
>      rev-prefix = "v";
> -    ignoredVersions = "a.*";
> +    ignoredVersions = "(a|b).*";
>    };

It does look nicer indeed.

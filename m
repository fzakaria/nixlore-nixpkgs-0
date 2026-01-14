From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpd-mpris: 0.4.1 -> 0.4.3
Date: Wed, 14 Jan 2026 18:35:24 +0000
Message-ID: <480061.rc2691594520@nixpkgs.nixlore.dev>
In-Reply-To: <480061.patch.6c658e8c35da@nixpkgs.nixlore.dev>
References: <480061@nixpkgs.nixlore.dev> <480061.patch.6c658e8c35da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480061#discussion_r2691594520
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpd-mpris/package.nix b/pkgs/by-name/mp/mpd-mpris/package.nix
> @@ -2,37 +2,31 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "natsukagami";
>      repo = "mpd-mpris";
> -    rev = "v${version}";
> -    sha256 = "sha256-QxPkGWpCWiyEbChH9SHeD+SiV8k0c/G7MG/azksP3xU=";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-w8OH34JW++OYLpNIHfQvc45dFyU/wVWVa+vEwWb8VqU=";

Similarly, please use a separate commit for modernizing these attributes (use also `tag` and not `rev` in this commit).

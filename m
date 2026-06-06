From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.curl-cffi: 0.14.0 -> 0.15.0
Date: Sat, 06 Jun 2026 16:25:56 +0000
Message-ID: <528539.rc3367828854@nixpkgs.nixlore.dev>
In-Reply-To: <528539@nixpkgs.nixlore.dev>
References: <528539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528539#discussion_r3367828854
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -27,19 +27,22 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "yt-dlp";
>      repo = "yt-dlp";
> -    tag = version;
> -    hash = "sha256-A4LUCuKCjpVAOJ8jNoYaC3mRCiKH0/wtcsle0YfZyTA=";
> +    rev = "0f45ecc920f31c3c5704c62bad8da2e2844ff9bc";
> +    # tag = finalAttrs.version;

I think it would be better to just have a comment explaining why we're using this specific version than just having tag version commented out?

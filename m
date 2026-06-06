From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.curl-cffi: 0.14.0 -> 0.15.0
Date: Sat, 06 Jun 2026 16:06:14 +0000
Message-ID: <528539.rc3367797686@nixpkgs.nixlore.dev>
In-Reply-To: <528539.rc3367184624@nixpkgs.nixlore.dev>
References: <528539@nixpkgs.nixlore.dev> <528539.rc3367184624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528539#discussion_r3367797686
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -157,7 +160,7 @@ python3Packages.buildPythonApplication rec {
>    };
>  
>    meta = {
> -    changelog = "https://github.com/yt-dlp/yt-dlp/blob/${version}/Changelog.md";
> +    # changelog = "https://github.com/yt-dlp/yt-dlp/blob/${finalAttrs.src.tag}/Changelog.md";

That's a better solution, thank you. Done.

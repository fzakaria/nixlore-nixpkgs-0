From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.curl-cffi: 0.14.0 -> 0.15.0
Date: Sat, 06 Jun 2026 11:09:30 +0000
Message-ID: <528539.rc3367184624@nixpkgs.nixlore.dev>
In-Reply-To: <528539@nixpkgs.nixlore.dev>
References: <528539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528539#discussion_r3367184624
X-GitHub-Login: 4evy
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

I think we can keep the changelog and just have rev here?

so it's like `"https://github.com/yt-dlp/yt-dlp/blob/${finalAttrs.src.rev}/Changelog.md";` (e.g https://github.com/yt-dlp/yt-dlp/blob/0f45ecc920f31c3c5704c62bad8da2e2844ff9bc/Changelog.md)

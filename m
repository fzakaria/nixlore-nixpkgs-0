From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readability-cli: 2.4.5 -> 2.4.5-unstable-2026-01-07
Date: Thu, 08 Jan 2026 23:14:55 +0000
Message-ID: <477763.rc2674220574@nixpkgs.nixlore.dev>
In-Reply-To: <477763.rc2673791756@nixpkgs.nixlore.dev>
References: <477763@nixpkgs.nixlore.dev> <477763.rc2673791756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477763#discussion_r2674220574
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readability-cli/package.nix b/pkgs/by-name/re/readability-cli/package.nix
> @@ -9,26 +9,24 @@
> [...]
> +  version = "2.4.5-unstable-2026-01-07";
>  
>    src = fetchFromGitLab {
>      owner = "gardenappl";
>      repo = "readability-cli";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-fkXhAXbvCj5eRkPcv0Q7ryZeGdERI/lHHg64EDyK2F4=";
> +    # Use a hash revision until the upstream repository is bumped

Removed.

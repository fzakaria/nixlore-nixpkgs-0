From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nhentai: Bump urllib3 dependency
Date: Sun, 16 Nov 2025 14:31:13 +0000
Message-ID: <462239.rc2531994391@nixpkgs.nixlore.dev>
In-Reply-To: <462239.patch.3348120410a7@nixpkgs.nixlore.dev>
References: <462239@nixpkgs.nixlore.dev> <462239.patch.3348120410a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462239#discussion_r2531994391
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nhentai/package.nix b/pkgs/by-name/nh/nhentai/package.nix
> @@ -59,11 +52,15 @@ python.pkgs.buildPythonApplication rec {
>      beautifulsoup4
>      tabulate
>      iso8601
> -    urllib3
> +    python313Packages.urllib3

Why don't you just use `urllib3` to let it get from `python.pkgs`???

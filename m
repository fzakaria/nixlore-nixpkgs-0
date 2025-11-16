From: "DashieTM" <DashieTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nhentai: Bump urllib3 dependency
Date: Sun, 16 Nov 2025 14:37:11 +0000
Message-ID: <462239.rc2531997663@nixpkgs.nixlore.dev>
In-Reply-To: <462239.rc2531994391@nixpkgs.nixlore.dev>
References: <462239@nixpkgs.nixlore.dev> <462239.rc2531994391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462239#discussion_r2531997663
X-GitHub-Login: DashieTM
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

Wait that is a thing? Alright, sorry, did just that.

From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: build JAR from source
Date: Fri, 05 Dec 2025 17:36:53 +0000
Message-ID: <467584.rc2593444447@nixpkgs.nixlore.dev>
In-Reply-To: <467584.rc2592091920@nixpkgs.nixlore.dev>
References: <467584@nixpkgs.nixlore.dev> <467584.rc2592091920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467584#discussion_r2593444447
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
> @@ -1,39 +1,85 @@
> [...]
> -  src = fetchzip {
> -    url = "https://github.com/theotherp/nzbhydra2/releases/download/v${version}/nzbhydra2-${version}-generic.zip";
> -    hash = "sha256-00XlNTwn/7Ve6q0MrJyu/WzL1imbygHcWHb1Z4FiI6Y=";
> -    stripRoot = false;
> +  src = fetchFromGitHub {
> +    owner = "theotherp";
> +    repo = pname;
> +    rev = "v${version}";

thanks, done

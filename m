From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etesync-dav: fix compatibility with Radicale 3.6
Date: Fri, 27 Feb 2026 05:10:08 +0000
Message-ID: <494473.rc2862554995@nixpkgs.nixlore.dev>
In-Reply-To: <494473.patch.d637c631f17c@nixpkgs.nixlore.dev>
References: <494473@nixpkgs.nixlore.dev> <494473.patch.d637c631f17c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494473#discussion_r2862554995
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etesync-dav/package.nix b/pkgs/by-name/et/etesync-dav/package.nix
> @@ -18,6 +18,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      hash = "sha256-y4BhU2kSn+RWqc5+pJQFhbwfat9cMWD0ED0EXJp25cY=";
>    };
>  
> +  patches = [
> +    ./radicale-3-6-compat.patch

Please add upstream link here

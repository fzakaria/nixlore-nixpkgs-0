From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fop: 2.8 -> 2.11
Date: Tue, 07 Oct 2025 22:11:36 +0000
Message-ID: <449669.rc2412044452@nixpkgs.nixlore.dev>
In-Reply-To: <449669.rc2412025884@nixpkgs.nixlore.dev>
References: <449669@nixpkgs.nixlore.dev> <449669.rc2412025884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449669#discussion_r2412044452
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fop/package.nix b/pkgs/by-name/fo/fop/package.nix
> @@ -1,61 +1,43 @@
> [...]
> -    hash = "sha256-b7Av17wu6Ar/npKOiwYqzlvBFSIuXTpqTacM1sxtBvc=";
> +    url = "https://dlcdn.apache.org/xmlgraphics/fop/source/fop-${version}-src.tar.gz";
> +    hash = "sha256-uY6cUjmyuenfK3jAWvugsYa5qg8rbnvRZZ6qA/g2fZM=";
>    };
>  
> -  patches = [
> -    (fetchpatch {
> -      name = "CVE-2024-28168.patch";

Put this into the commit message? (And wrap commit message body at 72 chars.)

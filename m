From: "namebee" <namebee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fop: 2.8 -> 2.11
Date: Tue, 07 Oct 2025 21:59:39 +0000
Message-ID: <449669.rc2412025884@nixpkgs.nixlore.dev>
In-Reply-To: <449669.patch.8ed021a3e534@nixpkgs.nixlore.dev>
References: <449669@nixpkgs.nixlore.dev> <449669.patch.8ed021a3e534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449669#discussion_r2412025884
X-GitHub-Login: namebee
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

This patch has been part of Apache FOP since 2.10 https://github.com/apache/xmlgraphics-fop/commit/d96ba9a11710d02716b6f4f6107ebfa9ccec7134

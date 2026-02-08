From: "ZZBaron" <ZZBaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jchempaint: init at 3.4-SNAPSHOT-2025-10-15
Date: Sun, 08 Feb 2026 04:29:28 +0000
Message-ID: <454739.rc2778545825@nixpkgs.nixlore.dev>
In-Reply-To: <454739.rc2778448327@nixpkgs.nixlore.dev>
References: <454739@nixpkgs.nixlore.dev> <454739.rc2778448327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454739#discussion_r2778545825
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jc/jchempaint/package.nix b/pkgs/by-name/jc/jchempaint/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +maven.buildMavenPackage rec {
> +  pname = "jchempaint";
> +  version = "3.4-SNAPSHOT-2025-10-15"; # "3.4-SNAPSHOT" is the version given in the pom.xml
> +
> +  src = fetchFromGitHub {
> +    owner = "JChemPaint";
> +    repo = "jchempaint";
> +    tag = "nightly";

ah right. what should i put instead? the rev from:
`nix-prefetch-github JChemPaint jchempaint --rev nightly` ?

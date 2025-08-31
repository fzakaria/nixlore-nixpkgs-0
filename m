From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-relevant-history: 2022-09-15 -> 1.0.0
Date: Sun, 31 Aug 2025 11:46:52 +0000
Message-ID: <437324.rc2312423600@nixpkgs.nixlore.dev>
In-Reply-To: <437324.rc2303858184@nixpkgs.nixlore.dev>
References: <437324@nixpkgs.nixlore.dev> <437324.rc2303858184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437324#discussion_r2312423600
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-relevant-history/package.nix b/pkgs/by-name/gi/git-relevant-history/package.nix
> @@ -8,7 +8,7 @@
>  
>  python3.pkgs.buildPythonApplication {
>    pname = "git-relevant-history";
> -  version = "2022-09-15";
> +  version = "1.0.0";
>    format = "setuptools";
>    src = fetchFromGitHub {

> * ignore this package, or

You can add `# nixpkgs-update: no auto update` somewhere, see https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#nixpkgs-maintainer-faq.

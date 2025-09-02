From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hii: init at 1.1.5
Date: Tue, 02 Sep 2025 16:36:41 +0000
Message-ID: <439604.rc2316623185@nixpkgs.nixlore.dev>
In-Reply-To: <439604.rc2316496597@nixpkgs.nixlore.dev>
References: <439604@nixpkgs.nixlore.dev> <439604.rc2316496597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439604#discussion_r2316623185
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hii/package.nix b/pkgs/by-name/hi/hii/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildGoModule {
> +  pname = "hii";
> +  version = "1.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "nmeum";
> +    repo = "hii";
> +    rev = "6c07f4955a85eb32fcc0589238d5a00c1a8722f2";

Then the version needs to be changed to `1.1.5-unstable-YYYY-MM-DD`.

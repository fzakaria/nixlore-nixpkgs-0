From: "raylas" <raylas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indigo: init at 0.1.10
Date: Fri, 27 Mar 2026 16:14:39 +0000
Message-ID: <503946.rc3001903219@nixpkgs.nixlore.dev>
In-Reply-To: <503946.rc2999662157@nixpkgs.nixlore.dev>
References: <503946@nixpkgs.nixlore.dev> <503946.rc2999662157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503946#discussion_r3001903219
X-GitHub-Login: raylas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/indigo/package.nix b/pkgs/by-name/in/indigo/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildGoModule rec {
> +  pname = "indigo";
> +  version = "0.1.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "bluesky-social";
> +    repo = "indigo";
> +    rev = "tap-v${version}";

Updated, thanks!

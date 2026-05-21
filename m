From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nengo: 4.0.0 -> 4.1.0
Date: Thu, 21 May 2026 03:39:54 +0000
Message-ID: <518880.rc3278494298@nixpkgs.nixlore.dev>
In-Reply-To: <518880.rc3278370354@nixpkgs.nixlore.dev>
References: <518880@nixpkgs.nixlore.dev> <518880.rc3278370354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518880#discussion_r3278494298
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nengo/default.nix b/pkgs/development/python-modules/nengo/default.nix
> @@ -10,16 +10,16 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "nengo";
>      repo = "nengo";
> -    tag = "v${version}";
> -    sha256 = "sha256-b9mPjKdewIqIeRrddV1/M3bghSyox7Lz6VbfSLCHZjA=";
> +    tag = "v4.1.0";
> +    sha256 = "sha256-yZDnttXU5qMmQwFESkhQb06BXcqPEiPYl54azS5b284=";

Done in https://github.com/NixOS/nixpkgs/commit/9ef736f8a86fe8ea7bb0ac92f0e1306490d9d894 and updated the license as well to match upstream.

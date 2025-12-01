From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker-{agent,cli,server}: build from source
Date: Mon, 01 Dec 2025 10:09:33 +0000
Message-ID: <465460.rc2576446068@nixpkgs.nixlore.dev>
In-Reply-To: <465460.patch.40829e80c6df@nixpkgs.nixlore.dev>
References: <465460@nixpkgs.nixlore.dev> <465460.patch.40829e80c6df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465460#discussion_r2576446068
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
> @@ -1,16 +1,17 @@
> [...]
> -  src = fetchzip {
> -    url = "https://github.com/woodpecker-ci/woodpecker/releases/download/v${version}/woodpecker-src.tar.gz";
> -    hash = srcHash;
> -    stripRoot = false;
> +  src = fetchFromGitHub {
> +    owner = "woodpecker-ci";
> +    repo = "woodpecker";
> +    rev = "v${version}";

`tag`

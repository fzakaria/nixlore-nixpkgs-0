From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker-{agent,cli,server}: build from source
Date: Mon, 01 Dec 2025 11:42:43 +0000
Message-ID: <465460.rc2576734420@nixpkgs.nixlore.dev>
In-Reply-To: <465460.rc2576446068@nixpkgs.nixlore.dev>
References: <465460@nixpkgs.nixlore.dev> <465460.rc2576446068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465460#discussion_r2576734420
X-GitHub-Login: 6543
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

done

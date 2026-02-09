From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-source: init
Date: Mon, 09 Feb 2026 02:20:05 +0000
Message-ID: <482877.rc2780307507@nixpkgs.nixlore.dev>
In-Reply-To: <482877.r3770885505@nixpkgs.nixlore.dev>
References: <482877@nixpkgs.nixlore.dev> <482877.r3770885505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482877#discussion_r2780307507
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/update.sh b/pkgs/development/compilers/dart/update.sh
> @@ -1,13 +1,13 @@
> [...]
>  set -euo pipefail
>  
>  latestVersion=$(curl -sL https://storage.googleapis.com/dart-archive/channels/stable/release/latest/VERSION | jq --raw-output .version)
>  currentVersion=$(nix eval --raw -f . dart.version)
>  
>  if [[ "$latestVersion" == "$currentVersion" ]]; then
> -  exit 0
> +  # exit 0

Why?

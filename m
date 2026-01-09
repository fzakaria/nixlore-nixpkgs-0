From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixfmt:_1.1.0_=E2=86=92_1.2.0?=
Date: Fri, 09 Jan 2026 11:02:16 +0000
Message-ID: <478361.rc2675759991@nixpkgs.nixlore.dev>
In-Reply-To: <478361.rc2675757701@nixpkgs.nixlore.dev>
References: <478361@nixpkgs.nixlore.dev> <478361.rc2675757701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478361#discussion_r2675759991
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt/update.sh b/pkgs/by-name/ni/nixfmt/update.sh
> @@ -22,6 +22,7 @@ EOF
>  
>  cabal2nix --jailbreak \
>    "https://github.com/nixos/nixfmt/archive/${release_tag}.tar.gz" \
> +  | nixfmt \

(That said, the fact this update script emits an unformatted file was frustrating me, so thanks for working on it!)

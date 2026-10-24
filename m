From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_dislocker:_0.7.3-unstable-2026-08-31_=E2=86=92_?= =?utf-8?q?0.7.4,_unbreak_on_Darwin?=
Date: Sat, 24 Oct 2026 20:53:44 +0000
Message-ID: <577186.rc4368484875@nixpkgs.nixlore.dev>
In-Reply-To: <577186.patch.3baf808366b4@nixpkgs.nixlore.dev>
References: <577186@nixpkgs.nixlore.dev> <577186.patch.3baf808366b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577186#discussion_r4368484875
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
> @@ -36,8 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = true; # runs some sanity checks against crypto library bindings
>  
> -  env.CFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-DFUSE_DARWIN_ENABLE_EXTENSIONS=0";
> -
>    passthru.updateScript = nix-update-script {
>      extraArgs = [ "--version=branch" ];
>    };

I can merge, but please remove this updateScript first

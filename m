From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flow: update, cleanup, fix
Date: Tue, 06 Jan 2026 22:13:31 +0000
Message-ID: <477168.rc2666460631@nixpkgs.nixlore.dev>
In-Reply-To: <477168.patch.99404e70a23f@nixpkgs.nixlore.dev>
References: <477168@nixpkgs.nixlore.dev> <477168.patch.99404e70a23f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477168#discussion_r2666460631
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow/package.nix b/pkgs/by-name/fl/flow/package.nix
> @@ -52,13 +60,24 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals stdenv.hostPlatform.isLinux [ inotify ]
>    );
>  
> +  installPhase = ''

do we need to run `runHook preInstall` and postInstall ?

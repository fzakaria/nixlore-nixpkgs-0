From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flow: update, cleanup, fix
Date: Tue, 06 Jan 2026 22:27:20 +0000
Message-ID: <477168.rc2666488278@nixpkgs.nixlore.dev>
In-Reply-To: <477168.rc2666460631@nixpkgs.nixlore.dev>
References: <477168@nixpkgs.nixlore.dev> <477168.rc2666460631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477168#discussion_r2666488278
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow/package.nix b/pkgs/by-name/fl/flow/package.nix
> @@ -52,13 +60,24 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals stdenv.hostPlatform.isLinux [ inotify ]
>    );
>  
> +  installPhase = ''

Yes! Done.

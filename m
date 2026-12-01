From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-pomodoro: 0.28.1 -> 1.1.1
Date: Tue, 01 Dec 2026 18:12:34 +0000
Message-ID: <521258.rc4758735657@nixpkgs.nixlore.dev>
In-Reply-To: <521258.rc4153421273@nixpkgs.nixlore.dev>
References: <521258@nixpkgs.nixlore.dev> <521258.rc4153421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521258#discussion_r4758735657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/focustimer/package.nix b/pkgs/by-name/fo/focustimer/package.nix
> @@ -67,17 +72,23 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  postInstall = ''
> +    ln -s $out/bin/focus-timer $out/bin/gnome-pomodoro
> +  '';
> +
>    meta = {
>      homepage = "https://gnomepomodoro.org/";
>      description = "Time management utility for GNOME based on the pomodoro technique";

They will find it via a web search

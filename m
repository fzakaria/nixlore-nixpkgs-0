From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: Add libnotify support
Date: Wed, 19 Aug 2026 11:06:17 +0000
Message-ID: <553776.rc3812396211@nixpkgs.nixlore.dev>
In-Reply-To: <553776.patch.d346281183cb@nixpkgs.nixlore.dev>
References: <553776@nixpkgs.nixlore.dev> <553776.patch.d346281183cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553776#discussion_r3812396211
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
> @@ -74,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [

this should both be behind `lib.optionals stdenv.hostPlatform.isLinux` actually

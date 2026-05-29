From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nocturne: clean up dependencies for version 1.2.1
Date: Fri, 29 May 2026 20:41:03 +0000
Message-ID: <525632.rc3326816046@nixpkgs.nixlore.dev>
In-Reply-To: <525632.rc3326772814@nixpkgs.nixlore.dev>
References: <525632@nixpkgs.nixlore.dev> <525632.rc3326772814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525632#discussion_r3326816046
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
> @@ -85,12 +77,17 @@ stdenv.mkDerivation (finalAttrs: {
>      )
>    '';
>  
> +  patches = [ ./disable-navidrome-setup.patch ];

ref https://github.com/NixOS/nixpkgs/pull/525332#discussion_r3321391291

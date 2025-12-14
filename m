From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netatalk: 4.2.4 -> 4.3.2
Date: Sun, 14 Dec 2025 15:37:50 +0000
Message-ID: <465304.rc2617259001@nixpkgs.nixlore.dev>
In-Reply-To: <465304.rc2617235680@nixpkgs.nixlore.dev>
References: <465304@nixpkgs.nixlore.dev> <465304.rc2617235680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465304#discussion_r2617259001
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netatalk/package.nix b/pkgs/by-name/ne/netatalk/package.nix
> @@ -53,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
>      pam
>      cracklib
>      cups
> +    cmake

Good catch, removed.

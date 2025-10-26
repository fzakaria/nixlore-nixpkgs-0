From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stellarium, qt6Packages.qxlsx: fix build and migrate stellarium to pkgs/by-name
Date: Sun, 26 Oct 2025 18:29:46 +0000
Message-ID: <454427.rc2463958780@nixpkgs.nixlore.dev>
In-Reply-To: <454427.patch.ce0937bc1d8d@nixpkgs.nixlore.dev>
References: <454427@nixpkgs.nixlore.dev> <454427.patch.ce0937bc1d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454427#discussion_r2463958780
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/stellarium/default.nix b/pkgs/applications/science/astronomy/stellarium/default.nix
> @@ -42,34 +34,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      indilib
>      libnova
>      exiv2
>      md4c
>      nlopt
> -  ]
> -  ++ lib.optionals stdenv.hostPlatform.isLinux [
> -    qtwayland

Where did qtwayland go? (Isn't this commit supposed to have no side effects?)

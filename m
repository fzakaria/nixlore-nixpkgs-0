From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugdata: 0.9.1 -> 0.9.2, fix build on gcc15+
Date: Sun, 11 Jan 2026 21:07:20 +0000
Message-ID: <477825.rc2680284657@nixpkgs.nixlore.dev>
In-Reply-To: <477825.rc2680051551@nixpkgs.nixlore.dev>
References: <477825@nixpkgs.nixlore.dev> <477825.rc2680051551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477825#discussion_r2680284657
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
> @@ -53,36 +51,29 @@ stdenv.mkDerivation {
> [...]
> -    libsepol
> -    libthai
> +    libGLU
>      libxkbcommon
> -    libdatrie
> -    libepoxy
> -    lerc
> +    libX11

I received feedback on other PRs to change xorg to libX11 and friends, I think its to have more fine-grained imports

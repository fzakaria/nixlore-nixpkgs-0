From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-pass: enable on darwin
Date: Sat, 27 Dec 2025 08:05:16 +0000
Message-ID: <472021.rc2649015825@nixpkgs.nixlore.dev>
In-Reply-To: <472021.patch.ca5cc8379ccf@nixpkgs.nixlore.dev>
References: <472021@nixpkgs.nixlore.dev> <472021.patch.ca5cc8379ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472021#discussion_r2649015825
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass/darwin.nix b/pkgs/by-name/pr/proton-pass/darwin.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  inherit
> +    pname
> +    version
> +    meta
> +    ;

Not a big fan of this indentation, I tend to prefer to have all in one line but it's been a while since I last opened a PR for a new package and don't know if the linting rules have changed. Do you think it's possible to have this as `inherit pname version meta;` instead or if it will fail the linting check?

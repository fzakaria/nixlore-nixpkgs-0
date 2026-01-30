From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: move to by-name, refactor, fix #475835
Date: Fri, 30 Jan 2026 14:08:50 +0000
Message-ID: <476711.rc2746496331@nixpkgs.nixlore.dev>
In-Reply-To: <476711.patch.86e9f9795dff@nixpkgs.nixlore.dev>
References: <476711@nixpkgs.nixlore.dev> <476711.patch.86e9f9795dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476711#discussion_r2746496331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rawtherapee/package.nix b/pkgs/by-name/ra/rawtherapee/package.nix
> @@ -35,29 +35,33 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "RawTherapee";
> -    repo = "RawTherapee";
> -    tag = version;
> -    hash = "sha256-h8eWnw9I1R0l9WAI/DylsdA241qU9NhYGEPYz+JlE18=";
> +  src = fetchurl {
>      # The developers ask not to use the tarball from Github releases, see

But why? They give us no reason. Do they pregenerate some files or bundle some deps?

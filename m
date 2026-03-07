From: "betalars" <betalars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: move to by-name, refactor, fix #475835
Date: Sat, 07 Mar 2026 21:46:55 +0000
Message-ID: <476711.rc2900632750@nixpkgs.nixlore.dev>
In-Reply-To: <476711.rc2746496331@nixpkgs.nixlore.dev>
References: <476711@nixpkgs.nixlore.dev> <476711.rc2746496331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476711#discussion_r2900632750
X-GitHub-Login: betalars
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

@SuperSandro2000, I am kindly asking you -- if possible -- to not have this discussion on a MR that resolves Rawtherapee crashing on startup.

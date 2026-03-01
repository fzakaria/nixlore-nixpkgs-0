From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: move to by-name, refactor, fix #475835
Date: Sun, 01 Mar 2026 13:59:33 +0000
Message-ID: <476711.rc2869093130@nixpkgs.nixlore.dev>
In-Reply-To: <476711.rc2746496331@nixpkgs.nixlore.dev>
References: <476711@nixpkgs.nixlore.dev> <476711.rc2746496331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476711#discussion_r2869093130
X-GitHub-Login: pinpox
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

Is this a blocker or can we merge this? I'm waiting for the fix, since the current version of rawtherapee segfaults on start.

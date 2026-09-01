From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 26.8.1 -> 26.9.0
Date: Tue, 01 Sep 2026 15:26:47 +0000
Message-ID: <558747.rc3905673685@nixpkgs.nixlore.dev>
In-Reply-To: <558747.rc3905487994@nixpkgs.nixlore.dev>
References: <558747@nixpkgs.nixlore.dev> <558747.rc3905487994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558747#discussion_r3905673685
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -15,22 +15,22 @@
> [...]
> +  version = "26.9.0";
>    src = fetchFromGitHub {
>      name = "actualbudget-actual-source";
>      owner = "actualbudget";
>      repo = "actual";
>      tag = "v${version}";
> -    hash = "sha256-xOvcp4B3yz+v/XAx4wVQ5PgBia6z/7SWRGkFDlcc6J0=";
> +    hash = "sha256-OjGfmWICbPkrAd5SWqTLCxCcfZdYnRAUySDR47c3zIg=";

I've filed https://github.com/actualbudget/actual/issues/8843

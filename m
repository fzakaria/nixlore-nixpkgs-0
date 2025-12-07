From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colloid-icon-theme: 2025-02-09 -> 2025-07-19
Date: Sun, 07 Dec 2025 13:39:43 +0000
Message-ID: <448072.rc2596315772@nixpkgs.nixlore.dev>
In-Reply-To: <448072.patch.6ac4ea18c469@nixpkgs.nixlore.dev>
References: <448072@nixpkgs.nixlore.dev> <448072.patch.6ac4ea18c469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448072#discussion_r2596315772
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colloid-icon-theme/package.nix b/pkgs/by-name/co/colloid-icon-theme/package.nix
> @@ -44,18 +44,18 @@ lib.checkListOfEnum "colloid-icon-theme: scheme variants"
> [...]
> +    version = "2025-07-19";
>  
>      src = fetchFromGitHub {
>        owner = "vinceliuice";
>        repo = "colloid-icon-theme";
> -      tag = version;
> -      hash = "sha256-x2SSaIkKm1415avO7R6TPkpghM30HmMdjMFUUyPWZsk=";
> +      rev = version;

`tag` is correct here.

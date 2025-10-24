From: "brookst" <brookst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: 2.5.6 -> 2.5.7
Date: Fri, 24 Oct 2025 18:18:26 +0000
Message-ID: <455217.rc2461541390@nixpkgs.nixlore.dev>
In-Reply-To: <455217.rc2460360441@nixpkgs.nixlore.dev>
References: <455217@nixpkgs.nixlore.dev> <455217.rc2460360441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455217#discussion_r2461541390
X-GitHub-Login: brookst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
> @@ -24,13 +24,13 @@
> [...]
>    pname = "onedrive";
> -  version = "2.5.6";
> +  version = "2.5.7";
>  
>    src = fetchFromGitHub {
>      owner = "abraunegg";
>      repo = "onedrive";
>      rev = "v${finalAttrs.version}";

Changed. The recommendation is in the docs: https://nixos.org/manual/nixpkgs/stable/#fetchfromgithub

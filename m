From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Sat, 20 Sep 2025 17:08:16 +0000
Message-ID: <440950.rc2365716893@nixpkgs.nixlore.dev>
In-Reply-To: <440950.patch.00a877b5bfbd@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev> <440950.patch.00a877b5bfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#discussion_r2365716893
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
> @@ -12,26 +12,22 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-7AOdSk9XIXFCDyCus3XgOK3ZBVa4CvX+NFM0jHf7Wbs=";
> -
> -  env = {
> -    VERGEN_GIT_COMMIT_DATE = "2025-04-22";
> -    VERGEN_GIT_SHA = finalAttrs.src.tag;
> -  };

duplicate of https://github.com/NixOS/nixpkgs/pull/440950/files#r2365716458

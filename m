From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamos-devkit: 0.20240216.0 -> 0.20260803.0
Date: Mon, 10 Aug 2026 22:01:23 +0000
Message-ID: <551182.rc3753728041@nixpkgs.nixlore.dev>
In-Reply-To: <551182.patch.4643e0015898@nixpkgs.nixlore.dev>
References: <551182@nixpkgs.nixlore.dev> <551182.patch.4643e0015898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551182#discussion_r3753728041
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamos-devkit/package.nix b/pkgs/by-name/st/steamos-devkit/package.nix
> @@ -58,33 +87,37 @@ let
> [...]
>  
>    src = fetchFromGitLab {
>      domain = "gitlab.steamos.cloud";
>      owner = "devkit";
>      repo = "steamos-devkit";
>      rev = "v${version}";
> -    sha256 = "sha256-eOtESkGMIjcijAFITOcYKPsXH6xH/Xcj9D+OItMqebM=";
> +    sha256 = "sha256-gMeOVn5aMSlyLQ2CLCsdbPn0UZCi4otOFVGakAl7+T8=";

```suggestion
    hash = "sha256-gMeOVn5aMSlyLQ2CLCsdbPn0UZCi4otOFVGakAl7+T8=";
```

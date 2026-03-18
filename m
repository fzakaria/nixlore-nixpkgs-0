From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Wed, 18 Mar 2026 15:12:14 +0000
Message-ID: <500971.rc2954172885@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc2953007104@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc2953007104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2954172885
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -100,6 +125,73 @@ def validate_mounts(pattern: Pattern) -> List[Tuple[PathString, PathString, bool
>      return roots
>  
>  
> +def enumerate_patterns(
> +    allowed_patterns: any, required_features: List[str]

`:: AllowedPatterns`, defined (&unused 🤦🏿 ) earlier?

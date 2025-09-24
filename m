From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: Replace rec with finalAttrs; add djds@ to maintainers
Date: Wed, 24 Sep 2025 07:43:43 +0000
Message-ID: <445402.rc2374795458@nixpkgs.nixlore.dev>
In-Reply-To: <445402.patch.003ccb5827aa@nixpkgs.nixlore.dev>
References: <445402@nixpkgs.nixlore.dev> <445402.patch.003ccb5827aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445402#discussion_r2374795458
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restic/package.nix b/pkgs/by-name/re/restic/package.nix
> @@ -10,14 +10,14 @@
> [...]
>    pname = "restic";
>    version = "0.18.1";
>  
>    src = fetchFromGitHub {
>      owner = "restic";
>      repo = "restic";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

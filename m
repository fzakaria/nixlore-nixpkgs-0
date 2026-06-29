From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifupdown-ng: unstable-2025-09-12 -> 0.13.0, fix dependencies and check
Date: Mon, 29 Jun 2026 19:54:50 +0000
Message-ID: <536753.rc3494352029@nixpkgs.nixlore.dev>
In-Reply-To: <536753.patch.7504f4841890@nixpkgs.nixlore.dev>
References: <536753@nixpkgs.nixlore.dev> <536753.patch.7504f4841890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536753#discussion_r3494352029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifupdown-ng/package.nix b/pkgs/by-name/if/ifupdown-ng/package.nix
> @@ -5,41 +5,74 @@
> [...]
> +  version = "0.13.0";
>  
>    src = fetchFromGitHub {
>      owner = "ifupdown-ng";
>      repo = "ifupdown-ng";
> -    rev = "fb07d0824b20d178e7acca9e85296822ac2539ac";
> -    hash = "sha256-c06NbF0LpyK3hTMxCeWyQcUP9dL17hOm3993wjW/OzQ=";
> +    rev = "60777d0f33453335761e8ab94359e6b31a4c8c1a";

```suggestion
    tag = "ifupdown-ng-${finalAttrs.version}";
```
We should also migrate to finalAttrs

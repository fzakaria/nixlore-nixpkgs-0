From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cloudcompare: 2.13.2 -> 2.13.2-unstable-2026-08-21
Date: Wed, 26 Aug 2026 15:11:52 +0000
Message-ID: <555707.rc3864175972@nixpkgs.nixlore.dev>
In-Reply-To: <555707.patch.e6bb426ee84c@nixpkgs.nixlore.dev>
References: <555707@nixpkgs.nixlore.dev> <555707.patch.e6bb426ee84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555707#discussion_r3864175972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudcompare/package.nix b/pkgs/by-name/cl/cloudcompare/package.nix
> @@ -15,39 +14,39 @@
> [...]
> +  __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "CloudCompare";
>      repo = "CloudCompare";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-a/0lf3Mt5ZpLFRM8jAoqZer8pY1ROgPRY4dPt34Bk3E=";
> +    # tag = "v${finalAttrs.version}";

```suggestion
```

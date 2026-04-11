From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seanime: 3.5.0 -> 3.5.2, refactor
Date: Sat, 11 Apr 2026 02:28:49 +0000
Message-ID: <502411.rc3067433544@nixpkgs.nixlore.dev>
In-Reply-To: <502411.patch.f8ce33f97829@nixpkgs.nixlore.dev>
References: <502411@nixpkgs.nixlore.dev> <502411.patch.f8ce33f97829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502411#discussion_r3067433544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seanime/package.nix b/pkgs/by-name/se/seanime/package.nix
> @@ -2,53 +2,48 @@
> [...]
> +  version = "3.5.2";
> +
>    src = fetchFromGitHub {
>      owner = "5rahim";
>      repo = "seanime";
> -    rev = "v${version}";
> -    hash = "sha256-5A2gg0ZFy9JP42I6fh9dcVUkS7P+0aH7arT4gdjAYHM=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

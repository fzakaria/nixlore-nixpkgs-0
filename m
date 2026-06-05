From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfding: 1.7.2 -> 1.8.0
Date: Fri, 05 Jun 2026 04:39:00 +0000
Message-ID: <528214.rc3360399631@nixpkgs.nixlore.dev>
In-Reply-To: <528214.patch.d31d4d39a8f1@nixpkgs.nixlore.dev>
References: <528214@nixpkgs.nixlore.dev> <528214.patch.d31d4d39a8f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528214#discussion_r3360399631
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
> @@ -12,12 +12,12 @@ let
> [...]
>    src = fetchFromGitHub {
>      owner = "mrmn2";
>      repo = "PdfDing";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-a12Rq4fd3XEW6ZTsm8ISklpMu0ZKpeBrZXNh9My3vUQ=";
> +    hash = "sha256-ITOsKABToGMJDdCiWH3+nTuuTW5ZuMXcQYv0QyMb19I=";
>    };
>    pyproject = true;

```suggestion
strictDeps = true;
__structuredAttrs = true;
```
shall we while we're at it?

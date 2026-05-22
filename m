From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libarchive-c: modernize and migrate to pyproject
Date: Fri, 22 May 2026 22:32:56 +0000
Message-ID: <523006.rc3291479741@nixpkgs.nixlore.dev>
In-Reply-To: <523006.patch.cecae0fe8dfd@nixpkgs.nixlore.dev>
References: <523006@nixpkgs.nixlore.dev> <523006.patch.cecae0fe8dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523006#discussion_r3291479741
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libarchive-c/default.nix b/pkgs/development/python-modules/libarchive-c/default.nix
> @@ -8,17 +8,18 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Changaco";
> -    repo = "python-${pname}";
> -    tag = version;
> +    repo = "python-libarchive-c";
> +    tag = finalAttrs.version;
>      sha256 = "sha256-JqXTV1aD3k88OlW+8rT3xsDuW34+1xErG7hkupvL7Uo=";

```suggestion
    hash = "sha256-JqXTV1aD3k88OlW+8rT3xsDuW34+1xErG7hkupvL7Uo=";
```

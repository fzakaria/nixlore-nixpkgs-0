From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsncd: 1.5.1 -> 1.5.2
Date: Thu, 31 Jul 2025 10:13:01 +0000
Message-ID: <429795.rc2244953973@nixpkgs.nixlore.dev>
In-Reply-To: <429795.patch.9d0d5b874b6f@nixpkgs.nixlore.dev>
References: <429795@nixpkgs.nixlore.dev> <429795.patch.9d0d5b874b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429795#discussion_r2244953973
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ns/nsncd/package.nix b/pkgs/by-name/ns/nsncd/package.nix
> @@ -18,11 +18,11 @@ rustPlatform.buildRustPackage {
>    src = fetchFromGitHub {
>      owner = "twosigma";
>      repo = "nsncd";
> -    rev = "v${version}";
> -    hash = "sha256-0cFCX5pKvYv6yr4+X5kXGz8clNi/LYndFtHaxSmHN+I=";
> +    rev = "v.${version}";

```suggestion
    tag = "v.${version}";
```

There's an attribute for this now :-)

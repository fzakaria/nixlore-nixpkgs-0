From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fmt_11: remove version
Date: Thu, 16 Apr 2026 23:08:58 +0000
Message-ID: <510690.rc3096892926@nixpkgs.nixlore.dev>
In-Reply-To: <510690.patch.817748f1f0e9@nixpkgs.nixlore.dev>
References: <510690@nixpkgs.nixlore.dev> <510690.patch.817748f1f0e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510690#discussion_r3096892926
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cabinpkg/package.nix b/pkgs/by-name/ca/cabinpkg/package.nix
> @@ -2,32 +2,41 @@
> [...]
> +    sha256 = "sha256-sgWKYxNT22nw376ttGsTdg0AMzOwp8QH3E8mx0BZJTQ=";
> +  };
> +  mitama-cpp-result = fetchFromGitHub rec {
> +    owner = "loliGothicK";
> +    repo = "mitama-cpp-result";
> +    version = "11.0.0";
> +    tag = "v${version}";
> +    sha256 = "sha256-YqC19AarJgz5CagNI1wyHGJ3xoUeeufDDbjFvQwDOjo=";

```suggestion
    hash = "sha256-YqC19AarJgz5CagNI1wyHGJ3xoUeeufDDbjFvQwDOjo=";
```

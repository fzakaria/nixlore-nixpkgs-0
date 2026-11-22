From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: 2.4.2 -> 2.5.3
Date: Sun, 22 Nov 2026 13:09:58 +0000
Message-ID: <588520.rc4658233670@nixpkgs.nixlore.dev>
In-Reply-To: <588520.patch.a7f43f4eae58@nixpkgs.nixlore.dev>
References: <588520@nixpkgs.nixlore.dev> <588520.patch.a7f43f4eae58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588520#discussion_r4658233670
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -49,26 +56,36 @@ let
> [...]
>  in
>  # Build with clang even on Linux, because GCC uses absolutely obscene amounts of memory
>  # on this particular code base (OOM with 32GB memory and --cores 16 on GCC, succeeds
>  # with --cores 32 on clang).
>  clangStdenv.mkDerivation (finalAttrs: {
>    pname = "orca-slicer";
> -  version = "2.4.2";
> +  version = "2.5.1";

```nix
  pname = "orca-slicer";
  version = "2.5.2";

  src = fetchFromGitHub {
    owner = "OrcaSlicer";
    repo = "OrcaSlicer";
    tag = "v${finalAttrs.version}";
    hash = "sha256-OESLJGturzi1kwR9+Rje/md/dUFHo/kMxa0/2NIoG/Q=";
  };
```

2.5.2 was just released, I have built it successfully

From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcad: init at version 0.5.0
Date: Thu, 18 Jun 2026 20:04:28 +0000
Message-ID: <533059.rc3438587348@nixpkgs.nixlore.dev>
In-Reply-To: <533059.patch.394c12f73074@nixpkgs.nixlore.dev>
References: <533059@nixpkgs.nixlore.dev> <533059.patch.394c12f73074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533059#discussion_r3438587348
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "microcad";
> +  inherit version;
> +  __structuredAttrs = true;
> +
> +  src = fetchgit {
> +    url = "https://codeberg.org/microcad/microcad.git";
> +    rev = "refs/tags/v${version}"; # Can be a commit hash or a tag

```suggestion
    tag = "v${version}"; # Can be a commit hash or a tag
```

From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torch: init at 1.0.0-unstable-2026-10-27
Date: Wed, 23 Jul 2025 05:49:59 +0000
Message-ID: <427598.rc2224434793@nixpkgs.nixlore.dev>
In-Reply-To: <427598.patch.6e8c1ea369c0@nixpkgs.nixlore.dev>
References: <427598@nixpkgs.nixlore.dev> <427598.patch.6e8c1ea369c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427598#discussion_r2224434793
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/torch/package.nix b/pkgs/by-name/to/torch/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ninja,
> +  bzip2,
> +  zlib,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "torch";
> +  version = "0-unstable-2025-07-09";

They do have a 1.0.0 version tag and release
```suggestion
  version = "1.0.0-unstable-2025-07-09";
```
(not a suggestion to change the source, just 0 is used only if no versioning is used whatsoever)

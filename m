From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 13:42:26 +0000
Message-ID: <487045.rc2777560630@nixpkgs.nixlore.dev>
In-Reply-To: <487045.patch.e8c64222118d@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.patch.e8c64222118d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2777560630
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/millennium-64.nix b/pkgs/by-name/mi/millennium/millennium-64.nix
> @@ -0,0 +1,106 @@
> [...]
> +  pkg-config,
> +  git,
> +  cacert,
> +
> +  lib,
> +  stdenv,
> +  callPackage,
> +  fetchFromGitHub,

`callPackage` and `fetchFromGitHub` are listed as arguments but never used in this derivation. Removing unused parameters avoids confusion and keeps the package expression minimal.
```suggestion

```

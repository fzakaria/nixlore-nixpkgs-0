From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arashi: init at unstable-2025-08-14
Date: Thu, 14 Aug 2025 19:02:01 +0000
Message-ID: <433675.rc2277492231@nixpkgs.nixlore.dev>
In-Reply-To: <433675.patch.ce3fd0217d10@nixpkgs.nixlore.dev>
References: <433675@nixpkgs.nixlore.dev> <433675.patch.ce3fd0217d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433675#discussion_r2277492231
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/arashi-icon-theme/default.nix b/pkgs/data/icons/arashi-icon-theme/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "arashi-icon-theme";
> +  version = "unstable-2025-08-14";

The version number must start with a digit. If there is none, the [contribution guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning) say:

```suggestion
  version = "0-unstable-2025-08-14";
```

However, in this case the repo has versioned tags, so you should use a specific version instead:


```suggestion
  version = "25.08.3";
```

From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.cut: init at 2.2.0-unstable-2023-11-21
Date: Wed, 07 Jan 2026 13:05:02 +0000
Message-ID: <477579.rc2668369169@nixpkgs.nixlore.dev>
In-Reply-To: <477579.patch.171d889f2616@nixpkgs.nixlore.dev>
References: <477579@nixpkgs.nixlore.dev> <477579.patch.171d889f2616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477579#discussion_r2668369169
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv/scripts/cut.nix b/pkgs/by-name/mp/mpv/scripts/cut.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "mpv-cut";
> +  version = "2.2.0-unstable-2023-11-21";

```suggestion
  version = "0-unstable-2023-11-21";
```

The first number should be the latest tag before the used commit. As there wasn't a tag created, this should be "0".

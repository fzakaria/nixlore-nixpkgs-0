From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: add update script for r-ryantm
Date: Tue, 13 Jan 2026 16:27:20 +0000
Message-ID: <475512.rc2687158620@nixpkgs.nixlore.dev>
In-Reply-To: <475512.patch.1d250dd18c7a@nixpkgs.nixlore.dev>
References: <475512@nixpkgs.nixlore.dev> <475512.patch.1d250dd18c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475512#discussion_r2687158620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ieda/package.nix b/pkgs/by-name/ie/ieda/package.nix
> @@ -28,7 +28,7 @@
>  let
>    rootSrc = stdenv.mkDerivation {
>      pname = "iEDA-src";
> -    version = "2025-12-16";
> +    version = "0.1.0-unstable-2025-12-16";

```suggestion
    version = "0.0.0-unstable-2025-12-16";
```
then I think this is more correct

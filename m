From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grasp-backend: init at 1.0.1
Date: Wed, 28 Jan 2026 15:24:20 +0000
Message-ID: <483745.rc2737173360@nixpkgs.nixlore.dev>
In-Reply-To: <483745.patch.a33269e6616d@nixpkgs.nixlore.dev>
References: <483745@nixpkgs.nixlore.dev> <483745.patch.a33269e6616d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483745#discussion_r2737173360
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grasp-backend/package.nix b/pkgs/by-name/gr/grasp-backend/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +let
> +  inherit (python3.pkgs)
> +    buildPythonApplication
> +    hatchling
> +    hatch-vcs
> +    ;
> +in
> +buildPythonApplication (finalAttrs: {

```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
```

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typr: init at 1.0.1.20
Date: Tue, 23 Sep 2025 21:25:30 +0000
Message-ID: <444295.rc2373494153@nixpkgs.nixlore.dev>
In-Reply-To: <444295.patch.1981a619ae76@nixpkgs.nixlore.dev>
References: <444295@nixpkgs.nixlore.dev> <444295.patch.1981a619ae76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444295#discussion_r2373494153
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typr/package.nix b/pkgs/by-name/ty/typr/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  python3,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

```suggestion
python3Packages.buildPythonApplication rec {
```

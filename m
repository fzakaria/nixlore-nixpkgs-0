From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libparse-python: init at 0-unstable-2025-12-15
Date: Fri, 19 Dec 2025 08:49:53 +0000
Message-ID: <471693.rc2634236215@nixpkgs.nixlore.dev>
In-Reply-To: <471693.r3597591238@nixpkgs.nixlore.dev>
References: <471693@nixpkgs.nixlore.dev> <471693.r3597591238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471693#discussion_r2634236215
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libparse-python/package.nix b/pkgs/by-name/li/libparse-python/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +}:
> +
> +let
> +  pname = "libparse-python";
> +  version = "unstable-2025-12-15";
> +in
> +
> +pkgs.python3Packages.buildPythonPackage {

```suggestion
python3Packages.buildPythonPackage {
```

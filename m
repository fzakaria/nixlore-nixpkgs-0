From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysh: init at 1.0.4
Date: Mon, 09 Mar 2026 22:47:55 +0000
Message-ID: <486570.rc2908334316@nixpkgs.nixlore.dev>
In-Reply-To: <486570.patch.495330d3dec4@nixpkgs.nixlore.dev>
References: <486570@nixpkgs.nixlore.dev> <486570.patch.495330d3dec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486570#discussion_r2908334316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polysh/package.nix b/pkgs/by-name/po/polysh/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  python311Packages,
> +  fetchFromGitHub,
> +}:
> +python311Packages.buildPythonApplication {

```suggestion
python3Packages.buildPythonApplication {
```
If it really requires python 3.11, we cannot accept it again, sorry.

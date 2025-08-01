From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnsh: init at 0.1.5
Date: Fri, 01 Aug 2025 14:04:26 +0000
Message-ID: <430126.rc2248075765@nixpkgs.nixlore.dev>
In-Reply-To: <430126.patch.40a1c2ea56bc@nixpkgs.nixlore.dev>
References: <430126@nixpkgs.nixlore.dev> <430126.patch.40a1c2ea56bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430126#discussion_r2248075765
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rnsh/package.nix b/pkgs/by-name/rn/rnsh/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  python3Packages,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +with python3Packages;
> +buildPythonPackage rec {

```suggestion
  python3,
  nix-update-script,
}:

python3.pkgs.buildPythonApplication rec {
```

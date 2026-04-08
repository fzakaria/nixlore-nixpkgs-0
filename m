From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordreaper: init at 2.3.1
Date: Wed, 08 Apr 2026 06:57:08 +0000
Message-ID: <507653.rc3049664960@nixpkgs.nixlore.dev>
In-Reply-To: <507653.patch.56c0ca3eb4e1@nixpkgs.nixlore.dev>
References: <507653@nixpkgs.nixlore.dev> <507653.patch.56c0ca3eb4e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507653#discussion_r3049664960
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordreaper/package.nix b/pkgs/by-name/wo/wordreaper/package.nix
> @@ -0,0 +1,47 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonPackage rec {

```suggestion
python3Packages.buildPythonPackage (finalAttrs: {
```

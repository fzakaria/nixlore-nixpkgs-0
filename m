From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fill-voids: init at v2.1.0
Date: Sun, 24 Aug 2025 14:13:06 +0000
Message-ID: <435933.rc2296679127@nixpkgs.nixlore.dev>
In-Reply-To: <435933.patch.480c38b5aac4@nixpkgs.nixlore.dev>
References: <435933@nixpkgs.nixlore.dev> <435933.patch.480c38b5aac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435933#discussion_r2296679127
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fill-voids/default.nix b/pkgs/development/python-modules/fill-voids/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +}:
> +
> +let
> +  version = "2.1.0";
> +in
> +buildPythonPackage {
> +  name = "fill-voids";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```

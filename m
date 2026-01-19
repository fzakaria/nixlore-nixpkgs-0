From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qtile{,extra}: disable auto-update
Date: Mon, 19 Jan 2026 23:55:35 +0000
Message-ID: <481787.rc2706343832@nixpkgs.nixlore.dev>
In-Reply-To: <481787.patch.5c35fc62a061@nixpkgs.nixlore.dev>
References: <481787@nixpkgs.nixlore.dev> <481787.patch.5c35fc62a061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481787#discussion_r2706343832
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
> @@ -25,6 +25,8 @@
>  buildPythonPackage rec {
>    pname = "qtile-extras";
>    version = "0.34.1";
> +  # nixpkgs-update: no auto update
> +  # should be updated alongside with `qtile-extras`

```suggestion
  # should be updated alongside with `qtile`
```

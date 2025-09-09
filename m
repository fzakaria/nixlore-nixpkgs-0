From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-gnn: init at 1.0.3
Date: Tue, 09 Sep 2025 08:58:14 +0000
Message-ID: <439339.rc2332602907@nixpkgs.nixlore.dev>
In-Reply-To: <439339.patch.7314ccc3f25e@nixpkgs.nixlore.dev>
References: <439339@nixpkgs.nixlore.dev> <439339.patch.7314ccc3f25e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439339#discussion_r2332602907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-gnn/default.nix b/pkgs/development/python-modules/tensorflow-gnn/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "tensorflow-gnn";
> +  version = "1.0.3";
> +  format = "wheel";
> +
> +  disabled = pythonOlder "3.8";

We don't have such old versions, this can be omitted

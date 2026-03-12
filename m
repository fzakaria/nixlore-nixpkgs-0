From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-netgear-plus: init at 0.4.7
Date: Thu, 12 Mar 2026 09:52:27 +0000
Message-ID: <496282.rc2923468762@nixpkgs.nixlore.dev>
In-Reply-To: <496282.rc2920260511@nixpkgs.nixlore.dev>
References: <496282@nixpkgs.nixlore.dev> <496282.rc2920260511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496282#discussion_r2923468762
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-netgear-plus/default.nix b/pkgs/development/python-modules/py-netgear-plus/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pythonImportsCheck = [ "py_netgear_plus" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/foxey/py-netgear-plus/releases/tag/${src.tag}";

resolved in 26b342e265ae932caf11cee7a3cc71e337470a0b

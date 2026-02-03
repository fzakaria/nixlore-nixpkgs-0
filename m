From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyrime: init at 0.2.2
Date: Tue, 03 Feb 2026 21:26:29 +0000
Message-ID: <482592.rc2761074567@nixpkgs.nixlore.dev>
In-Reply-To: <482592.patch.6418868074cf@nixpkgs.nixlore.dev>
References: <482592@nixpkgs.nixlore.dev> <482592.patch.6418868074cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482592#discussion_r2761074567
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrime/default.nix b/pkgs/development/python-modules/pyrime/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "pyrime" ];
> +
> +  meta = {
> +    description = "rime for python";
> +    homepage = "https://pyrime.readthedocs.io/";

```suggestion
    homepage = "https://pyrime.readthedocs.io/";
    changelog = "https://github.com/rimeinn/pyrime/releases/tag/${finalAttrs.src.tag}";
```

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrsync: init at 0.3
Date: Wed, 28 Jan 2026 01:41:02 +0000
Message-ID: <484131.rc2734504200@nixpkgs.nixlore.dev>
In-Reply-To: <484131.patch.d57e088c5e99@nixpkgs.nixlore.dev>
References: <484131@nixpkgs.nixlore.dev> <484131.patch.d57e088c5e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484131#discussion_r2734504200
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btrsync/default.nix b/pkgs/development/python-modules/btrsync/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  propagatedBuildInputs = [ btrfs-progs ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "btrsync" ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
```
this is the default in `buildPythonPackage`
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L420

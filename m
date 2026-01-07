From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yamlcore: init at 0.0.4
Date: Wed, 07 Jan 2026 01:50:26 +0000
Message-ID: <471711.rc2666808602@nixpkgs.nixlore.dev>
In-Reply-To: <471711.patch.7e5998202e2e@nixpkgs.nixlore.dev>
References: <471711@nixpkgs.nixlore.dev> <471711.patch.7e5998202e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471711#discussion_r2666808602
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlcore/default.nix b/pkgs/development/python-modules/yamlcore/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  dependencies = [
> +    pyyaml
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +  enabledTestPaths = [ "tests/*.py" ];
> +
> +  # This ensures the module can be imported after building

```suggestion
```
Please remove this redundant comment.

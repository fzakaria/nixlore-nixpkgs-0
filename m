From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.deeptutor: init at 1.4.2
Date: Tue, 30 Jun 2026 08:35:38 +0000
Message-ID: <535249.rc3497327466@nixpkgs.nixlore.dev>
In-Reply-To: <535249.patch.8e0424acad99@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev> <535249.patch.8e0424acad99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249#discussion_r3497327466
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeptutor/default.nix b/pkgs/development/python-modules/deeptutor/default.nix
> @@ -0,0 +1,193 @@
> [...]
> +  pythonImportsCheck = [ "deeptutor" ];
> +  enabledTestPaths = [
> +    "tests"
> +  ];
> +  disabledTestPaths = [
> +    "tests/scripts/test_cli_kit.py" # Missing _cli_kit.py file
> +    "tests/services/rag/test_llamaindex_storage_layout.py" # KeyError: 'storage_path
> +    "tests/services/config/test_chat_params_config.py" # Strict params requrements

```suggestion
    "tests/services/config/test_chat_params_config.py" # Strict params requirements
```

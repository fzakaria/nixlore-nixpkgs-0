From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.deeptutor: init at 1.4.2
Date: Tue, 30 Jun 2026 08:36:41 +0000
Message-ID: <535249.rc3497333430@nixpkgs.nixlore.dev>
In-Reply-To: <535249.patch.8e0424acad99@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev> <535249.patch.8e0424acad99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249#discussion_r3497333430
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeptutor/default.nix b/pkgs/development/python-modules/deeptutor/default.nix
> @@ -0,0 +1,193 @@
> [...]
> +    "tests"
> +  ];
> +  disabledTestPaths = [
> +    "tests/scripts/test_cli_kit.py" # Missing _cli_kit.py file
> +    "tests/services/rag/test_llamaindex_storage_layout.py" # KeyError: 'storage_path
> +    "tests/services/config/test_chat_params_config.py" # Strict params requrements
> +    "tests/services/search/test_web_search_runtime.py" # Regex error
> +    "tests/services/test_prompt_manager.py" # Importing prompt fails becouse of wrong naming

```suggestion
    "tests/services/test_prompt_manager.py" # Importing prompt fails because of wrong naming
```

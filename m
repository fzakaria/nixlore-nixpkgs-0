From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] simplelogin: init module and package
Date: Sun, 03 May 2026 14:06:37 +0000
Message-ID: <515907.rc3178224989@nixpkgs.nixlore.dev>
In-Reply-To: <515907.rc3177303415@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev> <515907.rc3177303415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907#discussion_r3178224989
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiospamc/default.nix b/pkgs/development/python-modules/aiospamc/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    mock
> +    trustme
> +  ];
> +
> +  pythonImportsCheck = [ "aiospamc" ];
> +
> +  disabledTestPaths = [
> +    "tests/test_cli.py"

They rely on a fixture that spawns a genuine spamd instance

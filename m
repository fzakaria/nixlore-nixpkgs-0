From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependencies, set mainProgram, add pillow-jxl-plugin
Date: Sun, 26 Jul 2026 10:52:09 +0000
Message-ID: <543307.rc3652315604@nixpkgs.nixlore.dev>
In-Reply-To: <543307.r4781491947@nixpkgs.nixlore.dev>
References: <543307@nixpkgs.nixlore.dev> <543307.r4781491947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543307#discussion_r3652315604
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-jpegxl-plugin/default.nix b/pkgs/development/python-modules/pillow-jpegxl-plugin/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    pillow
> +  ];
> +
> +  doCheck = false;
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pythonImportsCheckHook

`pythonImportsCheckHook` is already included by `buildPythonPackage`

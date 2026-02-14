From: "KunyaKud" <KunyaKud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependecies, set mainProgram
Date: Sat, 14 Feb 2026 19:15:17 +0000
Message-ID: <462517.rc2807814059@nixpkgs.nixlore.dev>
In-Reply-To: <462517.rc2573298950@nixpkgs.nixlore.dev>
References: <462517@nixpkgs.nixlore.dev> <462517.rc2573298950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462517#discussion_r2807814059
X-GitHub-Login: KunyaKud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-jpegxl-plugin/default.nix b/pkgs/development/python-modules/pillow-jpegxl-plugin/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  doCheck = false;
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pythonImportsCheckHook
> +    numpy
> +    py3exiv2
> +  ];

It seems to fail `pythonImportsCheck`
`ModuleNotFoundError: No module named 'pillow_jxl.pillow_jxl'`

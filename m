From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependecies, set mainProgram
Date: Sun, 30 Nov 2025 02:11:15 +0000
Message-ID: <462517.rc2573298950@nixpkgs.nixlore.dev>
In-Reply-To: <462517.patch.9464247f1992@nixpkgs.nixlore.dev>
References: <462517@nixpkgs.nixlore.dev> <462517.patch.9464247f1992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462517#discussion_r2573298950
X-GitHub-Login: Aleksanaa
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

So this doesn't work?

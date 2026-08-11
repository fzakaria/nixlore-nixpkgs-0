From: "KunyaKud" <KunyaKud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependencies, set mainProgram, add pillow-jxl-plugin
Date: Tue, 11 Aug 2026 17:12:18 +0000
Message-ID: <543307.rc3760115668@nixpkgs.nixlore.dev>
In-Reply-To: <543307.rc3758676306@nixpkgs.nixlore.dev>
References: <543307@nixpkgs.nixlore.dev> <543307.rc3758676306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543307#discussion_r3760115668
X-GitHub-Login: KunyaKud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-jxl-plugin/default.nix b/pkgs/development/python-modules/pillow-jxl-plugin/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    numpy
> +    py3exiv2

Removed `py3exiv2` until `pyexiv2` gets packaged

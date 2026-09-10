From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnx: 1.21.0 -> 1.22.0
Date: Thu, 10 Sep 2026 17:00:00 +0000
Message-ID: <531985.rc3981551208@nixpkgs.nixlore.dev>
In-Reply-To: <531985.patch.3318f06243a6@nixpkgs.nixlore.dev>
References: <531985@nixpkgs.nixlore.dev> <531985.patch.3318f06243a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531985#discussion_r3981551208
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnx/package.nix b/pkgs/by-name/on/onnx/package.nix
> @@ -23,25 +23,30 @@ let
> [...]
>      owner = "onnx";
>      repo = "onnx";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-eF6BdTwTuHh6ckuLGN1d6z2GLU47lPqtzu4zIv8+cTs=";
> +    hash = "sha256-gc65t/VN3kdvV9tiFoOk6Sw+OZe4Udgm3VcZPP9gzpE=";
>    };
>  
> +  # We can't use pythonRelaxDeps as we're not using buildPythonPackage

You could try adding the `pythonRelaxDepsHook` manually, but I'm not sure that will work.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnx-asr: init at 0.10.2
Date: Mon, 16 Feb 2026 15:06:08 +0000
Message-ID: <490362.rc2812872756@nixpkgs.nixlore.dev>
In-Reply-To: <490362.patch.917e09135793@nixpkgs.nixlore.dev>
References: <490362@nixpkgs.nixlore.dev> <490362.patch.917e09135793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490362#discussion_r2812872756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx-asr/default.nix b/pkgs/development/python-modules/onnx-asr/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    numpy
> +    onnxruntime
> +  ]
> +  ++ lib.optionals (pythonOlder "3.11") [
> +    typing-extensions

```suggestion
```
we are in the process of removing python 3.10

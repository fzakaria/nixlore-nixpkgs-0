From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnx-asr: init at 0.10.2
Date: Sat, 14 Feb 2026 12:22:24 +0000
Message-ID: <490362.rc2807439833@nixpkgs.nixlore.dev>
In-Reply-To: <490362.patch.917e09135793@nixpkgs.nixlore.dev>
References: <490362@nixpkgs.nixlore.dev> <490362.patch.917e09135793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490362#discussion_r2807439833
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx-asr/default.nix b/pkgs/development/python-modules/onnx-asr/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  hatchling,
> +  hatch-vcs,
> +
> +  # build-time deps for the custom hatch build hook that generates
> +  # ONNX preprocessor models (listed in pyproject.toml [dependency-groups] build)
> +  numpy,
> +  onnx,
> +  onnxscript,

We don't have onnxscript packaged, so you can't have built this package as indicated.

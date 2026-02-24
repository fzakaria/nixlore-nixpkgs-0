From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Tue, 24 Feb 2026 18:52:17 +0000
Message-ID: <489829.rc2848980575@nixpkgs.nixlore.dev>
In-Reply-To: <489829.rc2841902335@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.rc2841902335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2848980575
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -0,0 +1,231 @@
> [...]
> +  alsa-lib,
> +  eigen,
> +  gtest,
> +  nlohmann_json,
> +  onnxruntime,
> +
> +  # optional features
> +  cudaSupport ? onnxruntime.cudaSupport,

I specifically asked the CUDA team and they told me it is not supported.

That means we use `config.cudaSupport`.

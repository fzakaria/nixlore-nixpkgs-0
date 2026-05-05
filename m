From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.openwakeword: init at 0.6.0
Date: Tue, 05 May 2026 18:58:02 +0000
Message-ID: <516731.rc3190855411@nixpkgs.nixlore.dev>
In-Reply-To: <516731@nixpkgs.nixlore.dev>
References: <516731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516731#discussion_r3190855411
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openwakeword/default.nix b/pkgs/development/python-modules/openwakeword/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      inherit hash;
> +    };
> +
> +  embeddingTflite = fetchModel "embedding_model.tflite" "sha256-wK6iHrhKTOkKCMhw2kG3pxc7RSaeajIHxx1nxA86Wdg=";
> +  embeddingOnnx = fetchModel "embedding_model.onnx" "sha256-cNFkKQwdCV0dTuFJvF4AVDJQpzFrWfMdBWz/e9MHXB8=";
> +  melspectrogramTflite = fetchModel "melspectrogram.tflite" "sha256-lvoK3MtujPlcsURlQJoaKJjuSpaoW7ntPH6w5ovxY+g=";
> +  melspectrogramOnnx = fetchModel "melspectrogram.onnx" "sha256-uisOD4t7h1NposicsTNg/1O6xDbyiVzO2fR5+mXrF28=";
> +  sileroVad = fetchModel "silero_vad.onnx" "sha256-o16/Uv085fFGmyo2FY26dhvEe5c+ozgrMYbKFbH1ryg=";

btw, why these specific models and not all of them?
or those specifically edited in [the PR](https://github.com/dscripka/openWakeWord/pull/50/changes#diff-eab8943f41eace689b0e6f863d6b458b69aea3f9bda94242eccb09115c73fe1b)?

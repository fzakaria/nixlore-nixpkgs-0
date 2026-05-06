From: "ZachDavies" <ZachDavies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.openwakeword: init at 0.6.0
Date: Wed, 06 May 2026 00:39:49 +0000
Message-ID: <516731.rc3192352648@nixpkgs.nixlore.dev>
In-Reply-To: <516731.rc3190590991@nixpkgs.nixlore.dev>
References: <516731@nixpkgs.nixlore.dev> <516731.rc3190590991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516731#discussion_r3192352648
X-GitHub-Login: ZachDavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openwakeword/default.nix b/pkgs/development/python-modules/openwakeword/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    dest="$out/lib/python3.13/site-packages/openwakeword/resources/models"
> +    mkdir -p "$dest"
> +    cp ${embeddingTflite}      "$dest/embedding_model.tflite"
> +    cp ${embeddingOnnx}        "$dest/embedding_model.onnx"
> +    cp ${melspectrogramTflite} "$dest/melspectrogram.tflite"
> +    cp ${melspectrogramOnnx}   "$dest/melspectrogram.onnx"
> +    cp ${sileroVad}            "$dest/silero_vad.onnx"
> +  '';

Successfully installed openwakeword-0.6.0-py3-none-any.whl
/nix/store/w708nqm6lvvikrq8d3x45g96hzfij0r8-stdenv-linux/setup: line 259: python.sitePackages: command not found
error: builder for '/nix/store/3mdimblx88kxsh58bfr36gnj1y97c6x7-python3.13-openwakeword-0.6.0.drv' failed with exit code 127;
       last 25 log lines:
       > adding 'openwakeword/model.py'
       > adding 'openwakeword/train.py'
       > adding 'openwakeword/utils.py'
       > adding 'openwakeword/vad.py'
       > adding 'openwakeword-0.6.0.dist-info/licenses/LICENSE'
       > adding 'openwakeword-0.6.0.dist-info/METADATA'
       > adding 'openwakeword-0.6.0.dist-info/WHEEL'
       > adding 'openwakeword-0.6.0.dist-info/top_level.txt'
       > adding 'openwakeword-0.6.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built openwakeword-0.6.0-py3-none-any.whl
       > Finished creating a wheel...
       > /build/openwakeword-0.6.0/dist /build/openwakeword-0.6.0
       > Unpacking to: unpacked/openwakeword-0.6.0...OK
       > Repacking wheel as ./openwakeword-0.6.0-py3-none-any.whl...OK
       > /build/openwakeword-0.6.0
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for openwakeword-0.6.0-py3-none-any.whl
       > Finished executing pythonRuntimeDepsCheck
       > Running phase: installPhase
       > Executing pypaInstallPhase
       > Successfully installed openwakeword-0.6.0-py3-none-any.whl
       > /nix/store/w708nqm6lvvikrq8d3x45g96hzfij0r8-stdenv-linux/setup: line 259: python.sitePackages: command not found
       For full logs, run:
           nix log /nix/store/3mdimblx88kxsh58bfr36gnj1y97c6x7-python3.13-openwakeword-0.6.0.drv
           
           i get this error if i try using python.sitePackages

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow: 2.19.0 -> 2.20.0
Date: Fri, 26 Sep 2025 23:24:53 +0000
Message-ID: <436579.rc2383660058@nixpkgs.nixlore.dev>
In-Reply-To: <436579.rc2383650565@nixpkgs.nixlore.dev>
References: <436579@nixpkgs.nixlore.dev> <436579.rc2383650565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436579#discussion_r2383660058
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -195,7 +195,7 @@ effectiveStdenv.mkDerivation rec {
>      (lib.cmakeFeature "ONNX_CUSTOM_PROTOC_EXECUTABLE" (lib.getExe protobuf))
>      (lib.cmakeBool "onnxruntime_BUILD_SHARED_LIB" true)
>      (lib.cmakeBool "onnxruntime_BUILD_UNIT_TESTS" doCheck)
> -    (lib.cmakeBool "onnxruntime_USE_FULL_PROTOBUF" false)
> +    (lib.cmakeBool "onnxruntime_USE_FULL_PROTOBUF" true)

It does. :face_holding_back_tears:

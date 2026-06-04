From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] onnxruntime: add OpenVINO EP support
Date: Thu, 04 Jun 2026 08:34:16 +0000
Message-ID: <527714.rc3354614993@nixpkgs.nixlore.dev>
In-Reply-To: <527714.rc3353554105@nixpkgs.nixlore.dev>
References: <527714@nixpkgs.nixlore.dev> <527714.rc3353554105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527714#discussion_r3354614993
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -390,6 +412,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      inherit protobuf;
>      tests = lib.optionalAttrs pythonSupport {
>        python = python3Packages.onnxruntime;
> +      withTests = onnxruntime.override { openvinoSupport = false; };

happy to confirm that this is no longer necessary :tada:

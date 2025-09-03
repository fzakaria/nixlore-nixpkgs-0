From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: fix build
Date: Wed, 03 Sep 2025 03:36:46 +0000
Message-ID: <438551.rc2317671286@nixpkgs.nixlore.dev>
In-Reply-To: <438551.rc2316738823@nixpkgs.nixlore.dev>
References: <438551@nixpkgs.nixlore.dev> <438551.rc2316738823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438551#discussion_r2317671286
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -118,7 +128,7 @@ buildPythonPackage {
>      description = "Cross platform OCR Library based on OnnxRuntime";
>      homepage = "https://github.com/RapidAI/RapidOCR";
>      license = with lib.licenses; [ asl20 ];

Done.

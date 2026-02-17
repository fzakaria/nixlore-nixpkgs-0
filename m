From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnx-asr: init at 0.10.2
Date: Tue, 17 Feb 2026 16:02:16 +0000
Message-ID: <490362.rc2817817180@nixpkgs.nixlore.dev>
In-Reply-To: <490362.patch.917e09135793@nixpkgs.nixlore.dev>
References: <490362@nixpkgs.nixlore.dev> <490362.patch.917e09135793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490362#discussion_r2817817180
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx-asr/default.nix b/pkgs/development/python-modules/onnx-asr/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [
> +    "onnx_asr"
> +  ];
> +
> +  meta = {
> +    description = "Lightweight Python package for Automatic Speech Recognition using ONNX models";

```suggestion
    description = "Lightweight Automatic Speech Recognition using ONNX models";
```

From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sentence-transformers: 5.1.2 -> 5.2.0
Date: Fri, 12 Dec 2025 23:19:28 +0000
Message-ID: <469957.rc2615826523@nixpkgs.nixlore.dev>
In-Reply-To: <469957.patch.4a77c965ddb7@nixpkgs.nixlore.dev>
References: <469957@nixpkgs.nixlore.dev> <469957.patch.4a77c965ddb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469957#discussion_r2615826523
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/optimum-onnx/default.nix b/pkgs/development/python-modules/optimum-onnx/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  optional-dependencies = {
> +    onnxruntime = [
> +      onnxruntime
> +    ];
> +    onnxruntime-gpu = [
> +      # onnxruntime-gpu
> +    ];

Just comment this out, like in sentence-transformers

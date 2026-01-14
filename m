From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-model-optimization: init at 0.8.0
Date: Wed, 14 Jan 2026 21:18:48 +0000
Message-ID: <479831.rc2692082371@nixpkgs.nixlore.dev>
In-Reply-To: <479831.rc2688437477@nixpkgs.nixlore.dev>
References: <479831@nixpkgs.nixlore.dev> <479831.rc2688437477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479831#discussion_r2692082371
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-model-optimization/default.nix b/pkgs/development/python-modules/tensorflow-model-optimization/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    tensorflow
> +    tf-keras
> +  ];
> +
> +  pythonImportsCheck = [ "tensorflow_model_optimization" ];
> +
> +  meta = with lib; {
> +    description = "A suite of tools that users, both novice and advanced can use to optimize machine learning models for deployment and execution";

Updated to use the official short description from https://github.com/tensorflow/model-optimization as a sentence.

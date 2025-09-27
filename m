From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow: 2.19.0 -> 2.20.0
Date: Sat, 27 Sep 2025 16:14:06 +0000
Message-ID: <436579.rc2384232651@nixpkgs.nixlore.dev>
In-Reply-To: <436579.rc2384180555@nixpkgs.nixlore.dev>
References: <436579@nixpkgs.nixlore.dev> <436579.rc2384180555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436579#discussion_r2384232651
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -23,6 +23,7 @@
>    pythonSupport ? true,
>    cudaSupport ? config.cudaSupport,
>    ncclSupport ? config.cudaSupport,
> +  onnxruntimeUseFullProtobuf ? false,

updated in commits 5f4414443c137a9d49f6fcfa8d2bb50f943dcdb6 + ededda6875cadf59433e397df5644a80558524e4

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow: 2.19.0 -> 2.20.0
Date: Sat, 27 Sep 2025 14:05:07 +0000
Message-ID: <436579.rc2384180555@nixpkgs.nixlore.dev>
In-Reply-To: <436579.patch.5f4414443c13@nixpkgs.nixlore.dev>
References: <436579@nixpkgs.nixlore.dev> <436579.patch.5f4414443c13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436579#discussion_r2384180555
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -23,6 +23,7 @@
>    pythonSupport ? true,
>    cudaSupport ? config.cudaSupport,
>    ncclSupport ? config.cudaSupport,
> +  onnxruntimeUseFullProtobuf ? false,

I think that reads better as a flag using the `with` prefix, so `withFullProtobuf`. WDYT?

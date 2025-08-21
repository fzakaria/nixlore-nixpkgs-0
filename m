From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages_{11,12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Thu, 21 Aug 2025 21:12:55 +0000
Message-ID: <434827.rc2292146643@nixpkgs.nixlore.dev>
In-Reply-To: <434827.patch.ded7bc01f5e8@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev> <434827.patch.ded7bc01f5e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827#discussion_r2292146643
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
> @@ -42,7 +42,8 @@ buildBazelPackage rec {
>      hash = "sha256-Rq5pAVmxlWBVnph20fkAwbfy+iuBNlfFy14poDPd5h0=";
>    };
>  
> -  bazel = buildPackages.bazel_5;
> +  #bazel = buildPackages.bazel_5;

Are we sure to keep these comments?

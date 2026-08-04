From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-npu-driver: 1.28.0 -> 1.35.0
Date: Tue, 04 Aug 2026 11:30:55 +0000
Message-ID: <549075.rc3711906420@nixpkgs.nixlore.dev>
In-Reply-To: <549075.patch.2cfa66b08fcb@nixpkgs.nixlore.dev>
References: <549075@nixpkgs.nixlore.dev> <549075.patch.2cfa66b08fcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549075#discussion_r3711906420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
> @@ -31,26 +32,28 @@ stdenv.mkDerivation rec {
> [...]
>      substituteInPlace third_party/yaml-cpp/CMakeLists.txt --replace-fail \
>        "cmake_minimum_required" \
>        "# cmake_minimum_required"
>  
>      substituteInPlace third_party/CMakeLists.txt --replace-fail \
>        "include(cmake/level-zero.cmake)" \
> -      ""
> +      "include(cmake/FindLevelZero.cmake)" \

```suggestion
      "include(cmake/FindLevelZero.cmake)"
```

From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jart-jsoncpp: init at 0-unstable-2025-10-25
Date: Sat, 25 Oct 2025 01:08:37 +0000
Message-ID: <454770.rc2462318919@nixpkgs.nixlore.dev>
In-Reply-To: <454770.patch.ed6551c9e74f@nixpkgs.nixlore.dev>
References: <454770@nixpkgs.nixlore.dev> <454770.patch.ed6551c9e74f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454770#discussion_r2462318919
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jart-jsoncpp/package.nix b/pkgs/by-name/ja/jart-jsoncpp/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    ./double_conversion.patch
> +  ];
> +
> +  doCheck = true;
> +
> +  cmakeFlags = [
> +    "-DJSON_CPP_BUILD_TESTS=ON"
> +  ];

This is working

```
json.cpp> Test project /build/source/build
json.cpp>     Start 1: json_test
json.cpp>     Start 2: jsontestsuite_test
json.cpp> 1/2 Test #2: jsontestsuite_test ...............   Passed    0.00 sec
json.cpp> 2/2 Test #1: json_test ........................   Passed    0.03 sec
```

From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_7: fix bazelDeps hash
Date: Sat, 03 Jan 2026 19:24:53 +0000
Message-ID: <475668.rc2659099958@nixpkgs.nixlore.dev>
In-Reply-To: <475668.patch.e939dca0f93e@nixpkgs.nixlore.dev>
References: <475668@nixpkgs.nixlore.dev> <475668.patch.e939dca0f93e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475668#discussion_r2659099958
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_7/package.nix b/pkgs/by-name/ba/bazel_7/package.nix
> @@ -246,7 +246,7 @@ let
>        outputHashMode = "recursive";
>        outputHash =
>          if stdenv.hostPlatform.system == "x86_64-linux" then
> -          "sha256-yKy6IBIkjvN413kFMgkWCH3jAgF5AdpxrVnQyhgfWPA="
> +          "sha256-NeIuu+m9yVdjI/uW/zDJCTG4BhMDPN34FJp5LUV+Ejs="
>          else if stdenv.hostPlatform.system == "aarch64-linux" then
>            "sha256-NW/JMVC7k2jBW+d8syMl9L5tDB7SQENJtlMFjAKascI="
>          else if stdenv.hostPlatform.system == "aarch64-darwin" then

For darwin I'm getting
aarch64-darwin: `sha256-A8DlS71rJTcydxXVqIn5a2YcwaA1xgWJQk5CrT+B+zA=`
x86_64-darwin: `sha256-dBDQY3Y5XbtYTOalK9Si38s6DJJX0/e591L0xeRiT2Y=`

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] onnxruntime: 1.22.2 -> 1.23.1
Date: Fri, 16 Jan 2026 09:06:57 +0000
Message-ID: <450587.rc2697585622@nixpkgs.nixlore.dev>
In-Reply-To: <450587.patch.7dc4e470ad7d@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev> <450587.patch.7dc4e470ad7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587#discussion_r2697585622
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -296,26 +318,27 @@ effectiveStdenv.mkDerivation rec {
>      substituteInPlace cmake/libonnxruntime.pc.cmake.in \
>        --replace-fail '$'{prefix}/@CMAKE_INSTALL_ @CMAKE_INSTALL_
>      echo "find_package(cudnn_frontend REQUIRED)" > cmake/external/cudnn_frontend.cmake
> -
> -    # https://github.com/microsoft/onnxruntime/blob/c4f3742bb456a33ee9c826ce4e6939f8b84ce5b0/onnxruntime/core/platform/env.h#L249
> +  ''
> +  # https://github.com/microsoft/onnxruntime/blob/c4f3742bb456a33ee9c826ce4e6939f8b84ce5b0/onnxruntime/core/platform/env.h#L249

I really don't understand this obsession. A comment is rarely changed without changing the associated code. It's also ugly.

From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: add syclSupport; llama-cpp-sycl: init at 0.6.0
Date: Sat, 17 Oct 2026 16:03:54 +0000
Message-ID: <575183.rc4303378150@nixpkgs.nixlore.dev>
In-Reply-To: <575183.rc4303292548@nixpkgs.nixlore.dev>
References: <575183@nixpkgs.nixlore.dev> <575183.rc4303292548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575183#discussion_r4303378150
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -240,7 +265,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      "test-state-restore-fragmented"
>    ];
>  
> -  passthru = lib.optionalAttrs (!cudaSupport && !rocmSupport && !vulkanSupport) {
> +  passthru = lib.optionalAttrs (!cudaSupport && !rocmSupport && !syclSupport && !vulkanSupport) {

https://github.com/NixOS/nixpkgs/pull/575312

From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: always create the spirv2dxil output
Date: Sun, 01 Nov 2026 14:12:16 +0000
Message-ID: <581769.rc4435990996@nixpkgs.nixlore.dev>
In-Reply-To: <581769.rc4435950212@nixpkgs.nixlore.dev>
References: <581769@nixpkgs.nixlore.dev> <581769.rc4435950212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581769#discussion_r4435990996
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -357,6 +357,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      moveToOutput bin/spirv2dxil $spirv2dxil
>      moveToOutput "lib/libspirv_to_dxil*" $spirv2dxil
> +    mkdir -p $spirv2dxil

Yeah, thanks. I moved the `mkdir -p $spirv2dxil` line before the `moveToOutput` calls.

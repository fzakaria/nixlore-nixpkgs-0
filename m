From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] onnxruntime: 1.22.0 -> 1.22.2
Date: Mon, 15 Sep 2025 13:13:28 +0000
Message-ID: <437307.rc2348959333@nixpkgs.nixlore.dev>
In-Reply-To: <437307.rc2347647307@nixpkgs.nixlore.dev>
References: <437307@nixpkgs.nixlore.dev> <437307.rc2347647307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437307#discussion_r2348959333
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -268,7 +263,8 @@ effectiveStdenv.mkDerivation rec {
>  
>    passthru = {
>      inherit cudaSupport cudaPackages; # for the python module
> -    protobuf = protobuf_21;
> +    # protobuf = protobuf_21;

Yes, I wasn't sure it would build with the latest `protobuf`, but it seems that it's the case.

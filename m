From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] onnxruntime: 1.22.0 -> 1.22.2
Date: Sun, 14 Sep 2025 23:36:02 +0000
Message-ID: <437307.rc2347647307@nixpkgs.nixlore.dev>
In-Reply-To: <437307.patch.aa5693fc1933@nixpkgs.nixlore.dev>
References: <437307@nixpkgs.nixlore.dev> <437307.patch.aa5693fc1933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437307#discussion_r2347647307
X-GitHub-Login: happysalada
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

Im guessing you arent done here, otherwise is there a reason why you wanted to comment out rather than remove this line ?

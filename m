From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove unused let in definitions
Date: Tue, 17 Nov 2026 16:28:44 +0000
Message-ID: <478796.rc4602543472@nixpkgs.nixlore.dev>
In-Reply-To: <478796.patch.36566fd9509b@nixpkgs.nixlore.dev>
References: <478796@nixpkgs.nixlore.dev> <478796.patch.36566fd9509b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478796#discussion_r4602543472
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -61,7 +61,7 @@ let
>  
>    # It's necessary to consistently use backendStdenv when building with CUDA
>    # support, otherwise we get libstdc++ errors downstream
> -  stdenv = throw "Use effectiveStdenv instead";

guard binding

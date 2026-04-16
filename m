From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] dotnet: april 2026 releases
Date: Thu, 16 Apr 2026 04:09:08 +0000
Message-ID: <504538.rc3090729725@nixpkgs.nixlore.dev>
In-Reply-To: <504538.patch.25b82b35f811@nixpkgs.nixlore.dev>
References: <504538@nixpkgs.nixlore.dev> <504538.patch.25b82b35f811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504538#discussion_r3090729725
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -91,16 +74,12 @@ let
> [...]
>        }
>      );
>    };
>  
> +  callPackage = scope.callPackage;
> +
>    # combine an SDK with the runtime/packages from a base SDK
>    combineSdk =

I think this is dead code?

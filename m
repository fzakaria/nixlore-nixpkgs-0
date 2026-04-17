From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] dotnet: april 2026 releases
Date: Fri, 17 Apr 2026 12:56:44 +0000
Message-ID: <504538.rc3100428926@nixpkgs.nixlore.dev>
In-Reply-To: <504538.rc3090729725@nixpkgs.nixlore.dev>
References: <504538@nixpkgs.nixlore.dev> <504538.rc3090729725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504538#discussion_r3100428926
X-GitHub-Login: corngood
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

combineSdk is, yeah

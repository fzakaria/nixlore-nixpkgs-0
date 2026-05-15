From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: 2.0.1.19 -> 2.1.1.4
Date: Fri, 15 May 2026 11:35:34 +0000
Message-ID: <516773.rc3247890469@nixpkgs.nixlore.dev>
In-Reply-To: <516773.patch.2566511049b6@nixpkgs.nixlore.dev>
References: <516773@nixpkgs.nixlore.dev> <516773.patch.2566511049b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516773#discussion_r3247890469
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -42,31 +42,35 @@ let
> [...]
>      fetchSubmodules = true;
>    };
>  
>    postPatch = ''
> -    substituteInPlace ./src/PixiEditor/Helpers/VersionHelpers.cs \
> -      --replace-fail 'builder.Append(" Release Build");' 'builder.Append(" ${buildInfo.name}");' \
> -      --replace-fail 'return "Release";' 'return "${buildInfo.id}";';
> +      substituteInPlace ./src/PixiEditor/Helpers/VersionHelpers.cs \

I don't think the indentation should be changing here.

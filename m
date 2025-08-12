From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] spirv-llvm-translator: update all versions, support LLVM 20 and 21
Date: Tue, 12 Aug 2025 00:03:25 +0000
Message-ID: <432015.rc2268260175@nixpkgs.nixlore.dev>
In-Reply-To: <432015.rc2265452981@nixpkgs.nixlore.dev>
References: <432015@nixpkgs.nixlore.dev> <432015.rc2265452981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432015#discussion_r2268260175
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
> @@ -60,9 +60,27 @@ let
> [...]
> +    else
> +      fetchFromGitHub {
> +        owner = "KhronosGroup";
> +        repo = "SPIRV-Headers";
> +        # Latest commit on main branch as of 2025-08-10
> +        rev = "a7361efd139bf65de0e86d43b01b01e0b34d387f";
> +        hash = "sha256-Z03gXioXxtUviAmOXmPLHB/QaW3DQUGyaSXiAQj5UE4=";
> +      };

Changed it to just mark it as broken for the current version

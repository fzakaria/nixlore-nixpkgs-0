From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glslang: modernize
Date: Tue, 06 Jan 2026 17:56:42 +0000
Message-ID: <477412.rc2665763498@nixpkgs.nixlore.dev>
In-Reply-To: <477412.rc2665418288@nixpkgs.nixlore.dev>
References: <477412@nixpkgs.nixlore.dev> <477412.rc2665418288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477412#discussion_r2665763498
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glslang/package.nix b/pkgs/by-name/gl/glslang/package.nix
> @@ -26,48 +24,32 @@ stdenv.mkDerivation rec {
>      "dev"
>    ];
>  
> -  # These get set at all-packages, keep onto them for child drvs
> -  passthru = {
> -    spirv-tools = spirv-tools;
> -    spirv-headers = spirv-headers;
> -  };

Done

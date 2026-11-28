From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docfx: dotnet 8 -> 10
Date: Sat, 28 Nov 2026 20:02:23 +0000
Message-ID: <593433.rc4728606055@nixpkgs.nixlore.dev>
In-Reply-To: <593433.rc4726193979@nixpkgs.nixlore.dev>
References: <593433@nixpkgs.nixlore.dev> <593433.rc4726193979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593433#discussion_r4728606055
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docfx/package.nix b/pkgs/by-name/do/docfx/package.nix
> @@ -8,8 +8,8 @@ buildDotnetGlobalTool {
>    pname = "docfx";
>    version = "2.81.0";
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +  dotnet-sdk = dotnetCorePackages.sdk_10_0;
> +  dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;

Yeah, upstream references ASP.NET: https://github.com/dotnet/docfx/blob/v2.81.0/src/Docfx.App/Docfx.App.csproj#L26

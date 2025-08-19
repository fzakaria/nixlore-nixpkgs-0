From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.0.0-1.25319.11 -> 5.0.0-2.25371.17
Date: Tue, 19 Aug 2025 14:57:09 +0000
Message-ID: <434481.rc2285542945@nixpkgs.nixlore.dev>
In-Reply-To: <434481.rc2285487308@nixpkgs.nixlore.dev>
References: <434481@nixpkgs.nixlore.dev> <434481.rc2285487308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434481#discussion_r2285542945
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/runtimedownload.patch b/pkgs/by-name/ro/roslyn-ls/runtimedownload.patch
> @@ -0,0 +1,15 @@
> [...]
> ++++ b/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj
> +@@ -54,8 +54,8 @@
> +     <RuntimeIdentifiers Condition="'$(TargetRid)' == '' and '$(PortableTargetRid)' == ''">win-x64;win-arm64;linux-x64;linux-arm64;linux-musl-x64;linux-musl-arm64;osx-x64;osx-arm64</RuntimeIdentifiers>
> +
> +
> +-    <EnableRuntimePackDownload>false</EnableRuntimePackDownload>
> +-    <EnableAppHostPackDownload>false</EnableAppHostPackDownload>
> ++    <EnableRuntimePackDownload>true</EnableRuntimePackDownload>

Im happy to give it a go, but im not really that well versed in _how_ i would go about that

From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages_{8..11}: add support for cross compilation
Date: Wed, 30 Sep 2026 13:44:00 +0000
Message-ID: <564606.c5912542658@nixpkgs.nixlore.dev>
In-Reply-To: <564606@nixpkgs.nixlore.dev>
References: <564606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564606#issuecomment-5912542658
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still haven't been able to get v9 to build in cross (even for aarch64):
> 
> ```
>     /build/dotnet-9.0.121/src/runtime/src/coreclr/tools/aot/ILCompiler/ILCompiler.csproj : error NU1100: Unable to resolve 'Microsoft.NETCore.App.Runtime.linux-arm64 (= 9.0.20)' for 'net9.0'. PackageSourceMapping is enabled, the following source(s) were not considered: /build/dotnet-9.0.121/.dotnet/library-packs, prebuilt, previously-source-built, reference-packages, source-built-command-line-api, source-built-emsdk, source-built-source-build-externals, source-built-transport-arcade, source-built-transport-cecil, source-built-transport-emsdk. [/build/dotnet-9.0.121/src/runtime/Build.proj]
> ```
> 
> @liberodark I tried your patch to disable AOT/singlefile/R2R in ILCompiler, and some of the stuff from https://github.com/liberodark/dotnet_riscv/blob/master/scripts/build-net9.sh, but it doesn't seem to be enough.

Hi,

Sorry, I haven't had time to look into it.

Best Regards

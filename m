From: "turbcool" <turbcool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_10.vmr
Date: Tue, 30 Sep 2025 16:29:56 +0000
Message-ID: <431811.c3352963798@nixpkgs.nixlore.dev>
In-Reply-To: <431811@nixpkgs.nixlore.dev>
References: <431811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431811#issuecomment-3352963798
X-GitHub-Login: turbcool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting build errors that may be related to this issue. Not sure if this log would be useful, but anyways. As for the free space notification, i have enough.

```txt

...  more Installing here ...

-- Installing: /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/coreclr/linux.x64.Release/./libsuperpmi-shim-collector.so
    -- Installing: /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/coreclr/linux.x64.Release/./libsuperpmi-shim-counter.so
    -- Installing: /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/coreclr/linux.x64.Release/./libsuperpmi-shim-simple.so
    /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/src/coreclr
    Repo successfully built.
    Product binaries are available at /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/coreclr/linux.x64.Release
    ILCompiler.DependencyAnalysisFramework -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/ILCompiler.DependencyAnalysisFramework/x64/Release/ILCompiler.DependencyAnalysisFramework.dll
    ILCompiler.TypeSystem -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/ILCompiler.TypeSystem/x64/Release/ILCompiler.TypeSystem.dll
    ILCompiler.MetadataTransform -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/ILCompiler.MetadataTransform/x64/Release/ILCompiler.MetadataTransform.dll
    ILCompiler.Compiler -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/ILCompiler.Compiler/x64/Release/ILCompiler.Compiler.dll
    ILCompiler.RyuJit -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/ILCompiler.RyuJit/x64/Release/ILCompiler.RyuJit.dll
    ILCompiler_inbuild -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/ILCompiler_inbuild/x64/Release/ilc.dll
    Optimizing assemblies for size. This process might take a while.
    ILCompiler_inbuild -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/coreclr/linux.x64.Release/x64/ilc/
    ILCompiler.Diagnostics -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/ILCompiler.Diagnostics/x64/Release/ILCompiler.Diagnostics.dll
    ILCompiler.ReadyToRun -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/ILCompiler.ReadyToRun/x64/Release/ILCompiler.ReadyToRun.dll
    crossgen2_inbuild -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/crossgen2_inbuild/x64/Release/crossgen2.dll
    Optimizing assemblies for size. This process might take a while.
    crossgen2_inbuild -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/coreclr/linux.x64.Release/x64/crossgen2/
    DownlevelLibraryImportGenerator -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/DownlevelLibraryImportGenerator/Release/netstandard2.0/Microsoft.Interop.LibraryImportGenerator.Downlevel.dll
    ILCompiler.Build.Tasks -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/coreclr/linux.x64.Release/ilc-published/netstandard/ILCompiler.Build.Tasks.dll
    ILCompiler_publish -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/ILCompiler_publish/x64/Release/ilc.dll
    Generating native code
    ILCompiler_publish -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/coreclr/linux.x64.Release/ilc-published/
    crossgen2_publish -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/crossgen2_publish/x64/Release/crossgen2.dll
    Generating native code
    crossgen2_publish -> /build/dotnet-10.0.100-preview.7.25380.108/src/runtime/artifacts/bin/coreclr/linux.x64.Release/crossgen2-published/
  /build/dotnet-10.0.100-preview.7.25380.108/.dotnet/sdk/10.0.100-preview.7.25380.108/Microsoft.Common.CurrentVersion.targets(5381,5): error MSB3026: Could not copy "
  'runtime' failed during build.
  See '/build/dotnet-10.0.100-preview.7.25380.108/artifacts/log/Release/runtime/runtime.log' for more information.

Build FAILED.

/build/dotnet-10.0.100-preview.7.25380.108/repo-projects/Directory.Build.targets(598,5): error MSB3073: The command "/build/dotnet-10.0.100-preview.7.25380.108/src/runtime/build.sh --restore --build --pack --publish  --sourceBuild --fromVMR --configuration Release --verbosity minimal /p:TargetRid=linux-x64 /p:OfficialBuildId=20250730.108 /p:DotNetPackageVersionPropsPath=/build/dotnet-10.0.100-preview.7.25380.108/artifacts/obj/PackageVersions/PackageVersions.runtime.props /p:SourceBuiltAssetsDir=/build/dotnet-10.0.100-preview.7.25380.108/artifacts/assets/Release/ /p:SourceBuiltAssetManifestsDir=/build/dotnet-10.0.100-preview.7.25380.108/artifacts/obj/manifests/Release/runtime/ /p:RepositoryName=runtime /p:RepositoryUrl=https://github.com/dotnet/dotnet /p:PreviouslySourceBuiltNupkgCacheDir="/nix/store/4hs7kdxkshfgi6hqzm33xwr0w8g893g2-dotnet-stage0-sdk-10.0.100-preview.7.25380.108-artifacts/" /p:ReferencePackageNupkgCacheDir="/build/dotnet-10.0.100-preview.7.25380.108/prereqs/packages/reference/" /p:TrackPrebuiltUsageReportDir="/build/dotnet-10.0.100-preview.7.25380.108/artifacts/log/Release/runtime/" /p:SourceBuiltShippingPackagesDir=/build/dotnet-10.0.100-preview.7.25380.108/artifacts/packages/Release/Shipping/runtime/ /p:SourceBuiltNonShippingPackagesDir=/build/dotnet-10.0.100-preview.7.25380.108/artifacts/packages/Release/NonShipping/runtime/ /p:SourceBuiltPdbArtifactsDir=/build/dotnet-10.0.100-preview.7.25380.108/artifacts/SymStore/Release/runtime/ /p:SourceBuiltArtifactsBasePath=/build/dotnet-10.0.100-preview.7.25380.108/ /p:UsingToolMicrosoftNetCompilers=false /p:PortableBuild=true /p:PortableTargetRid=linux-x64 /p:RepoOriginalSourceRevisionId=46be99d54b6d3fcd027d87f697cd4a7a8658111a  -bl --arch x64 --os linux --bootstrap /p:DotNetBuildAllRuntimePacks=true > /build/dotnet-10.0.100-preview.7.25380.108/artifacts/log/Release/runtime/runtime.log 2>&1" exited with code 1. [/build/dotnet-10.0.100-preview.7.25380.108/repo-projects/runtime.proj]
    0 Warning(s)
    1 Error(s)
```

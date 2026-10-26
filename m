From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: october 2026 releases
Date: Mon, 26 Oct 2026 16:15:10 +0000
Message-ID: <579239.c6421034539@nixpkgs.nixlore.dev>
In-Reply-To: <579239@nixpkgs.nixlore.dev>
References: <579239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579239#issuecomment-6421034539
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error : Process terminated. Access Violation: Attempted to read or write protected memory. This is often an indication that other memory is corrupt. The application will be terminated since this platform does not support throwing an AccessViolationException. [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error :    at System.RuntimeExceptionHelpers.FailFast(String, Exception, String, RhFailFastReason, IntPtr, IntPtr) + 0x12d [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error :    at System.RuntimeExceptionHelpers.GetRuntimeException(ExceptionIDs) + 0x145 [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error :    at System.Runtime.EH.GetClasslibException(ExceptionIDs, IntPtr) + 0x34 [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error :    at ILCompiler.Sorting.Implementation.MergeSortCore`5.Merge(T[], TDataStructure, Int32, Int32, Int32, TComparer) + 0x10f [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error :    at ILCompiler.Sorting.Implementation.MergeSortCore`5.MergeSortHelper(TDataStructure, Int32, Int32, TComparer, T[]) + 0xec [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error :    at ILCompiler.Sorting.Implementation.MergeSortCore`5.ParallelSortApi(TDataStructure, TComparer) + 0xec [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error :    at ILCompiler.ReadyToRunCodegenCompilation.ComputeDependencyNodeDependencies(List`1) + 0x1e2 [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error :    at ILCompiler.DependencyAnalysisFramework.DependencyAnalyzer`2.ComputeMarkedNodes() + 0x9f [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error :    at ILCompiler.ReadyToRunCodegenCompilation.Compile(String) + 0x29 [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error :    at ILCompiler.Program.RunSingleCompilation(Dictionary`2, InstructionSetSupport, String, Dictionary`2, HashSet`1, ReadyToRunCompilerContext, Logger) + 0x1b08 [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error :    at ILCompiler.Program.Run() + 0xdc9 [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error :    at ILCompiler.Crossgen2RootCommand.<>c__DisplayClass208_0.<.ctor>b__0(ParseResult) + 0x3a3 [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error :    at System.CommandLine.Invocation.InvocationPipeline.Invoke(ParseResult) + 0xcb [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]
  /build/dotnet-10.0.114/src/sdk/src/Layout/redist/targets/Crossgen.targets(180,5): error :    at ILCompiler.Program.Main(String[] args) + 0x10c [/build/dotnet-10.0.114/src/sdk/src/Layout/redist/redist.csproj]

  Build FAILED.

```
edit: looks like this might be an intermittent stability problem on one of my builders :fearful:

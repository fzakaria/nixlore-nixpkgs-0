From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: add pixi-editor package
Date: Sat, 02 Aug 2025 13:04:07 +0000
Message-ID: <430369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430369
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #430314 (eventually).

First draft for a package. I have no idea what I'm doing tbh. Not familiar with .NET.

Currently I'm blocked by the following error when I try to build:

```
/nix/store/y8k05b19qi26l75llckkh6gksd0wdyfa-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): error NETSDK1004: Assets file '/build/source/src/PixiEditor.Linux/obj/project.assets.json' not found. Run a NuGet package restore to generate this file. [/build/source/src/PixiEditor.Linux/PixiEditor.Linux.csproj]
```

Can someone help? @NixOS/dotnet 

FYI: I'm on linux-aarch64

---
GitHub: https://github.com/NixOS/nixpkgs/pull/430369
base-commit: 37c8670ed90543737cc93035b8efd9c819da635f

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-nupkgs: revert patchelf to fix elf corruption
Date: Wed, 21 Oct 2026 18:24:02 +0000
Message-ID: <576897.c6323393619@nixpkgs.nixlore.dev>
In-Reply-To: <576897@nixpkgs.nixlore.dev>
References: <576897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576897#issuecomment-6323393619
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `patchelf` is still corrupting things:

```
       > /build/nuget.xbea66/fallback/grpc.tools/2.83.0-pre1/build/_protobuf/Google.Protobuf.Tools.targets(291,5): error MSB6006: "/build/nuget.xbea66/fallback/grpc.tools/2.83.0-pre1/tools/linux_x64/protoc" exited with code 139. [/build/source/NAPS2.Sdk/NAPS2.Sdk.csproj::TargetFramework=net10.0]
```

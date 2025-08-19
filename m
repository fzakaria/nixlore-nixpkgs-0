From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_10: 10.0.0-preview.6 -> 10.0.0-preview.7
Date: Tue, 19 Aug 2025 20:58:36 +0000
Message-ID: <433244.c3202203430@nixpkgs.nixlore.dev>
In-Reply-To: <433244@nixpkgs.nixlore.dev>
References: <433244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433244#issuecomment-3202203430
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that SDK failed on the restore stage:
```
dotnet-stage0-vmr>   /nix/build/nix-build-dotnet-stage0-vmr-10.0.0-preview.7.drv-4823-3598222530/dotnet-10.0.100-preview.7.25380.108/src/source-build-reference-packages/src/externalPackages/projects/MSBuildLocator.proj(20,5): error MSB3073: The command "/nix/build/nix-build-dotnet-stage0-vmr-10.0.0-preview.7.drv-4823-3598222530/dotnet-10.0.100-preview.7.25380.108/.dotnet/dotnet restore /bl:/nix/build/nix-build-dotnet-stage0-vmr-10.0.0-preview.7.drv-4823-3598222530/dotnet-10.0.100-preview.7.25380.108/src/source-build-reference-packages/artifacts/log/Release/MSBuildLocator/restore.binlog /nix/build/nix-build-dotnet-stage0-vmr-10.0.0-preview.7.drv-4823-3598222530/dotnet-10.0.100-preview.7.25380.108/src/source-build-reference-packages/src/externalPackages/src/MSBuildLocator/artifacts/clone/src/MSBuildLocator/Microsoft.Build.Locator.csproj /p:Configuration=Release /v:minimal > /nix/build/nix-build-dotnet-stage0-vmr-10.0.0-preview.7.drv-4823-3598222530/dotnet-10.0.100-preview.7.25380.108/src/source-build-reference-packages/artifacts/log/Release/MSBuildLocator/MSBuildLocator.log 2>&1 /p:DelaySign=false /p:PublicSign=true /p:EnablePackageValidation=false /p:Version=1.6.10" exited with code 1.
``` 
However I cannot find any associated error messages or any more info on why it failed.

From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garnet: 1.0.89 -> 1.0.99, adopt
Date: Mon, 23 Feb 2026 22:32:44 +0000
Message-ID: <484115.r3843871174@nixpkgs.nixlore.dev>
In-Reply-To: <484115@nixpkgs.nixlore.dev>
References: <484115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484115#pullrequestreview-3843871174
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The ofborg build failed:
```
Executing dotnetBuildHook
/nix/store/hqgvz6cm9dvmxb6cifyphzi1dv1yshzy-dotnet-sdk-10.0.102/share/dotnet/sdk/10.0.102/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): error NETSDK1005: Assets file '/build/source/main/GarnetServer/obj/project.assets.json' doesn't have a target for 'net9.0'. Ensure that restore has run and that you have included 'net9.0' in the TargetFrameworks for your project. [/build/source/main/GarnetServer/GarnetServer.csproj::TargetFramework=net9.0]
Build FAILED.
```

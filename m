From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_10.vmr: fix build on bash 5.3
Date: Thu, 07 Aug 2025 10:12:30 +0000
Message-ID: <431056.c3163433864@nixpkgs.nixlore.dev>
In-Reply-To: <431056@nixpkgs.nixlore.dev>
References: <431056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431056#issuecomment-3163433864
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431056`
Commit: `f97109a469fd8dc1424a7eb092bb96268ff5130e`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man

---

Error logs: `x86_64-linux`

dotnetCorePackages.dotnet_10.vmr
<pre>---------------------
SDK Version: 10.0.100-preview.6.25358.103

----------------
Installed an ASP.NET Core HTTPS development certificate.
To trust the certificate, run 'dotnet dev-certs https --trust'
Learn about HTTPS: https://aka.ms/dotnet-https

----------------
Write your first app: https://aka.ms/dotnet-hello-world
Find out what's new: https://aka.ms/dotnet-whats-new
Explore documentation: https://aka.ms/dotnet-docs
Report issues and find source on GitHub: https://github.com/dotnet/core
Use 'dotnet --help' to see available commands or visit: https://aka.ms/dotnet-cli
--------------------------------------------------------------------------------------
Package source with Name: Package source 1 added successfully.
Package source with Name: Package source 2 added successfully.
  ./.dotnet SDK directory exists...it will not be installed

./prep-source-build.sh: line 291:  6140 Segmentation fault         (core dumped) "$dotnetSdk/dotnet" build "$REPO_ROOT/eng/init-detect-binaries.proj" "/p:BinariesMode=Clean" "/p:AllowedBinariesFile=$REPO_ROOT/eng/allowed-sb-binaries.txt" "/p:BinariesPackagesDir=$packagesDir" "/bl:artifacts/log/prep-remove-binaries.binlog" "/fileLoggerParameters:LogFile=artifacts/log/prep-remove-binaries.log" "${positional_args[@]}"</pre>

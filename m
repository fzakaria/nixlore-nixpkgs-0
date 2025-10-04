From: "MrSom3body" <MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grayjay: 9 -> 10
Date: Sat, 04 Oct 2025 13:32:12 +0000
Message-ID: <448247.c3368238230@nixpkgs.nixlore.dev>
In-Reply-To: <448247@nixpkgs.nixlore.dev>
References: <448247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448247#issuecomment-3368238230
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to start Grayjay results into the following error:
```
You must install or update .NET to run this application.

App: /nix/store/kn8w4mr5220idz85rdzz4n1hzi28yipc-grayjay-10/lib/grayjay/Grayjay
Architecture: x64
Framework: 'Microsoft.NETCore.App', version '8.0.0' (x64)
.NET location: /nix/store/4nqxhis0pnnz2bxjaqzg8178h243cmng-dotnet-aspnetcore-runtime-9.0.9/share/dotnet

The following frameworks were found:
  9.0.9 at [/nix/store/4nqxhis0pnnz2bxjaqzg8178h243cmng-dotnet-aspnetcore-runtime-9.0.9/share/dotnet/shared/Microsoft.NETCore.App]

Learn more:
https://aka.ms/dotnet/app-launch-failed

To install missing framework, download:
https://aka.ms/dotnet-core-applaunch?framework=Microsoft.NETCore.App&framework_version=8.0.0&arch=x64&rid=linux-x64&os=nixos.25.11
```

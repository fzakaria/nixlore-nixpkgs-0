From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceshrimp: init at 2025.1-beta5.patch3.security2
Date: Sat, 15 Nov 2025 12:04:31 +0000
Message-ID: <434764.c3536422803@nixpkgs.nixlore.dev>
In-Reply-To: <434764@nixpkgs.nixlore.dev>
References: <434764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434764#issuecomment-3536422803
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine on aarch64-linux too. I can't run it on either platform though:

x86_64-linux
```
You must install or update .NET to run this application.

App: /nix/store/43bynm9bpizy422jkjvba3pq9s76cj38-iceshrimp.net-2025.1-beta5.patch3.security2/lib/iceshrimp.net/Iceshrimp.Backend
Architecture: x64
Framework: 'Microsoft.AspNetCore.App', version '9.0.0' (x64)
.NET location: /nix/store/vla28qyss9n8rb6811f94q3kwllv5kcs-dotnet-runtime-9.0.8/share/dotnet

No frameworks were found.

Learn more:
https://aka.ms/dotnet/app-launch-failed

To install missing framework, download:
https://aka.ms/dotnet-core-applaunch?framework=Microsoft.AspNetCore.App&framework_version=9.0.0&arch=x64&rid=linux-x64&os=nixos.25.05
```
aarch64-linux
```
You must install or update .NET to run this application.

App: /nix/store/m803b59pvsqbln1vi36srbjmwg73zxpl-iceshrimp.net-2025.1-beta5.patch3.security2/lib/iceshrimp.net/Iceshrimp.Backend
Architecture: arm64
Framework: 'Microsoft.AspNetCore.App', version '9.0.0' (arm64)
.NET location: /nix/store/75lxpyjxrjhz3w59dk8vqi9fha6lb747-dotnet-runtime-9.0.8/share/dotnet

No frameworks were found.

Learn more:
https://aka.ms/dotnet/app-launch-failed

To install missing framework, download:
https://aka.ms/dotnet-core-applaunch?framework=Microsoft.AspNetCore.App&framework_version=9.0.0&arch=arm64&rid=linux-arm64&os=nixos.25.11
```

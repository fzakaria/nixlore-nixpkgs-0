From: "dynnian" <dynnian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Fri, 12 Dec 2025 18:08:14 +0000
Message-ID: <464575.c3647591862@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-3647591862
X-GitHub-Login: dynnian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like csharp-ls is broken in nixpkgs 25.11 because of this bug.

```
You must install or update .NET to run this application.

App: /nix/store/5kjzdkp7jrq132zyxq2r91vbnl42z8bi-csharp-ls-0.20.0/lib/csharp-ls/csharp-ls
Architecture: x64
Framework: 'Microsoft.NETCore.App', version '9.0.0' (x64)
.NET location: /nix/store/jl3858nslcfn094yhs51hgq7sg6ksv6r-dotnet-sdk-10.0.100/share/dotnet

The following frameworks were found:
  10.0.0 at [/nix/store/jl3858nslcfn094yhs51hgq7sg6ksv6r-dotnet-sdk-10.0.100/share/dotnet/shared/Microsoft.NETCore.App]

Learn more:
https://aka.ms/dotnet/app-launch-failed

To install missing framework, download:
https://aka.ms/dotnet-core-applaunch?framework=Microsoft.NETCore.App&framework_version=9.0.0&arch=x64&rid=linux-x64&os=nixos.25.11

Process csharp-ls stderr finished
```

I only have dotnet 10 installed, I'll install dotnet 9 and see what happens.

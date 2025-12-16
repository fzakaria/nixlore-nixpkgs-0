From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Tue, 16 Dec 2025 12:40:44 +0000
Message-ID: <464575.c3660341299@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-3660341299
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well actually, I can build and run, but calling dotnet tools is still broken.

When running a net9.0 dotnet tool on a net9.0 project with the above setup, I get:

swagger:

```
You must install or update .NET to run this application.

App: /home/gaj/.nuget/packages/swashbuckle.aspnetcore.cli/9.0.6/tools/net9.0/any/dotnet-swagger.dll
Architecture: x64
Framework: 'Microsoft.NETCore.App', version '9.0.0' (x64)
.NET location: /nix/store/ykg62jcq8m0iwq2538mrjbin2gh094yd-dotnet-sdk-10.0.100/share/dotnet/

The following frameworks were found:
  10.0.0 at [/nix/store/ykg62jcq8m0iwq2538mrjbin2gh094yd-dotnet-sdk-10.0.100/share/dotnet/shared/Microsoft.NETCore.App]
```

dotnet-ef:

```
You must install or update .NET to run this application.

App: /home/gaj/.nuget/packages/dotnet-ef/9.0.11/tools/net8.0/any/tools/netcoreapp2.0/any/ef.dll
Architecture: x64
Framework: 'Microsoft.NETCore.App', version '9.0.0' (x64)
.NET location: /nix/store/ykg62jcq8m0iwq2538mrjbin2gh094yd-dotnet-sdk-10.0.100/share/dotnet/

The following frameworks were found:
  10.0.0 at [/nix/store/ykg62jcq8m0iwq2538mrjbin2gh094yd-dotnet-sdk-10.0.100/share/dotnet/shared/Microsoft.NETCore.App]
```

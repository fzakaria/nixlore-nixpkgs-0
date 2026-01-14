From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: january 2026 releases
Date: Wed, 14 Jan 2026 02:31:26 +0000
Message-ID: <479908.c3747410342@nixpkgs.nixlore.dev>
In-Reply-To: <479908@nixpkgs.nixlore.dev>
References: <479908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479908#issuecomment-3747410342
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream has broken the release metadata again

```
$ curl -L https://dotnetcli.blob.core.windows.net/dotnet/release-metadata/8.0/releases.json 2>/dev/null | grep aspnetcore-runtime-8.0.23-linux-x64.tar.gz -A1
          "url": "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.23/aspnetcore-runtime-8.0.23-linux-x64.tar.gz",
          "hash": "842fb896e6d496875cd6bb6943779ca8a7a9684170d7200b7ab2b53433aa151a9a1800998f9da5582237a690996d8168822e50b8d4be8cf9a512cbe7a2240e88"
$ curl -L https://dotnetcli.blob.core.windows.net/dotnet/release-metadata/8.0/releases.json 2>/dev/null | grep aspnetcore-runtime-8.0.22-linux-x64.tar.gz -A1
            "url": "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/8.0.22/aspnetcore-runtime-8.0.22-linux-x64.tar.gz",
            "hash": "842fb896e6d496875cd6bb6943779ca8a7a9684170d7200b7ab2b53433aa151a9a1800998f9da5582237a690996d8168822e50b8d4be8cf9a512cbe7a2240e88"
```

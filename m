From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sockseek: 3.0.5 -> 3.0.6
Date: Tue, 13 Oct 2026 20:13:18 +0000
Message-ID: <573742.c6154281100@nixpkgs.nixlore.dev>
In-Reply-To: <573742@nixpkgs.nixlore.dev>
References: <573742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573742#issuecomment-6154281100
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:
```
~ on ☁️  kfearsoff@gmail.com ❯ sockseek --help
You must install or update .NET to run this application.

App: /nix/store/ap82dwwkrr9k58xad1fz3pkf91gdbpbf-sockseek-3.0.5/lib/sockseek/sockseek
Architecture: x64
Framework: 'Microsoft.AspNetCore.App', version '10.0.0' (x64)
.NET location: /nix/store/nas4qyzmjjq5m8dlzw9qyimgb7f1r0ny-dotnet-runtime-10.0.12/share/dotnet

No frameworks were found.

Learn more:
https://aka.ms/dotnet/app-launch-failed

To install missing framework, download:
https://aka.ms/dotnet-core-applaunch?framework=Microsoft.AspNetCore.App&framework_version=10.0.0&arch=x64&rid=linux-x64&os=nixos.26.11
```
After:
```
~ on ☁️  kfearsoff@gmail.com ❯ sockseek --help
Usage: Sockseek <input> [OPTIONS]

  Required Arguments

    <input>                         A URL, search string, Soulseek link, or path to a local
                                    CSV/list file. Run `--help input` to view the accepted inputs.
...Omitted for brevity...
```
Tested [on personal repo](https://codeberg.org/KFears/NixOS-config/commit/20e19d1dfec0212fc1d776d987d205c031c1fef1)

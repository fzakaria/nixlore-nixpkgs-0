From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patreon-downloader: init at 32
Date: Mon, 20 Apr 2026 12:55:27 +0000
Message-ID: <507156.c4280917291@nixpkgs.nixlore.dev>
In-Reply-To: <507156@nixpkgs.nixlore.dev>
References: <507156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507156#issuecomment-4280917291
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507156`
Commit: `f47daa3370b09a63fdcbb6ae15818d575e5d6cde`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- patreon-downloader

---

Error logs: `x86_64-linux`

patreon-downloader
<pre>/build/source/PatreonDownloader.App/PatreonDownloader.App.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 10.0.6 ]
/build/source/PatreonDownloader.App/PatreonDownloader.App.csproj : error NU1102:   - Found 0 version(s) in /nix/store/khjn1b9gg901k7s2myag1s474nch3228-dotnet-sdk-10.0.202/share/dotnet/library-packs
/build/source/PatreonDownloader.App/PatreonDownloader.App.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-x64 with version (= 9.0.15)
/build/source/PatreonDownloader.App/PatreonDownloader.App.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 10.0.6 ]
/build/source/PatreonDownloader.App/PatreonDownloader.App.csproj : error NU1102:   - Found 0 version(s) in /nix/store/khjn1b9gg901k7s2myag1s474nch3228-dotnet-sdk-10.0.202/share/dotnet/library-packs
/build/source/PatreonDownloader.App/PatreonDownloader.App.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 9.0.15)
/build/source/PatreonDownloader.App/PatreonDownloader.App.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 10.0.6 ]
/build/source/PatreonDownloader.App/PatreonDownloader.App.csproj : error NU1102:   - Found 0 version(s) in /nix/store/khjn1b9gg901k7s2myag1s474nch3228-dotnet-sdk-10.0.202/share/dotnet/library-packs
/build/source/PatreonDownloader.App/PatreonDownloader.App.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 9.0.15)
/build/source/PatreonDownloader.App/PatreonDownloader.App.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 10.0.6 ]
/build/source/PatreonDownloader.App/PatreonDownloader.App.csproj : error NU1102:   - Found 0 version(s) in /nix/store/khjn1b9gg901k7s2myag1s474nch3228-dotnet-sdk-10.0.202/share/dotnet/library-packs
/build/source/PatreonDownloader.App/PatreonDownloader.App.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-x64 with version (= 9.0.15)
/build/source/PatreonDownloader.App/PatreonDownloader.App.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 10.0.6 ]
/build/source/PatreonDownloader.App/PatreonDownloader.App.csproj : error NU1102:   - Found 0 version(s) in /nix/store/khjn1b9gg901k7s2myag1s474nch3228-dotnet-sdk-10.0.202/share/dotnet/library-packs
  Failed to restore /build/source/submodules/UniversalDownloaderPlatform/UniversalDownloaderPlatform.Common/UniversalDownloaderPlatform.Common.csproj (in 128 ms).
  Failed to restore /build/source/submodules/UniversalDownloaderPlatform/UniversalDownloaderPlatform.DefaultImplementations/UniversalDownloaderPlatform.DefaultImplementations.csproj (in 284 ms).
  Failed to restore /build/source/submodules/UniversalDownloaderPlatform/UniversalDownloaderPlatform.Engine/UniversalDownloaderPlatform.Engine.csproj (in 284 ms).
  Failed to restore /build/source/submodules/UniversalDownloaderPlatform/UniversalDownloaderPlatform.PuppeteerEngine/UniversalDownloaderPlatform.PuppeteerEngine.csproj (in 669 ms).
  Failed to restore /build/source/PatreonDownloader.Implementation/PatreonDownloader.Implementation.csproj (in 674 ms).
  Failed to restore /build/source/PatreonDownloader.App/PatreonDownloader.App.csproj (in 675 ms).</pre>

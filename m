From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixieditor: 2.1.1.5->2.1.2.2
Date: Fri, 31 Jul 2026 08:55:20 +0000
Message-ID: <547665.c5141127144@nixpkgs.nixlore.dev>
In-Reply-To: <547665@nixpkgs.nixlore.dev>
References: <547665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547665#issuecomment-5141127144
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure what to do now but log says `DeviceId.Mac` does not exist so we may still need to update deps.json??

```
  pixieditor>   Restored /nix/build/nix-5950-2651591128/source/src/PixiEditor.Zoombox/PixiEditor.Zoombox.csproj (in 321 ms).
  pixieditor>   Restored /nix/build/nix-5950-2651591128/source/src/PixiEditor.UpdateModule/PixiEditor.UpdateModule.csproj (in 4 ms).
  pixieditor>   Restored /nix/build/nix-5950-2651591128/source/src/PixiEditor.UI.Common/PixiEditor.UI.Common.csproj (in 13 ms).
  pixieditor> /nix/build/nix-5950-2651591128/source/src/PixiEditor/PixiEditor.csproj : error NU1101: Unable to find package DeviceId.Mac. No packages exist with this id in source(s): _nix [/nix/build/nix-5950-2651591128/source/src/PixiEditor.Desktop/PixiEditor.Desktop.csproj]
  pixieditor>   Restored /nix/build/nix-5950-2651591128/source/src/PixiEditor.SVG/PixiEditor.SVG.csproj (in 5 ms).
  pixieditor>   Restored /nix/build/nix-5950-2651591128/source/src/PixiEditor.Platform/PixiEditor.Platform.csproj (in 16 ms).
  pixieditor>   Restored /nix/build/nix-5950-2651591128/source/src/PixiEditor.WasmApi.Gen/PixiEditor.WasmApi.Gen.csproj (in 441 ms).
  pixieditor>   Restored /nix/build/nix-5950-2651591128/source/src/PixiEditor.PixiAuth/PixiEditor.PixiAuth.csproj (in 2 ms).
  pixieditor>   Restored /nix/build/nix-5950-2651591128/source/src/PixiEditor.Platform.Standalone/PixiEditor.Platform.Standalone.csproj (in 10 ms).
  pixieditor> /nix/build/nix-5950-2651591128/source/src/PixiEditor.MacOs/PixiEditor.MacOs.csproj : error NU1101: Unable to find package DeviceId.Mac. No packages exist with this id in source(s): _nix [/nix/build/nix-5950-2651591128/source/src/PixiEditor.Desktop/PixiEditor.Desktop.csproj]
```

https://github.com/NixOS/nixpkgs/blob/6e046a96da8cdd8e784a50f553d7f8357f3e3a47/pkgs/by-name/pi/pixieditor/deps.json#L160-L169

we only specify DeviceId and DeviceId.Linux.

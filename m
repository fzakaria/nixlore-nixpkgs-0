From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Mon, 08 Sep 2025 17:58:46 +0000
Message-ID: <440684.c3267338763@nixpkgs.nixlore.dev>
In-Reply-To: <440684@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#issuecomment-3267338763
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the patch but it sadly didn't work

```console
nix-build -A ostui
this derivation will be built:
  /nix/store/mn6diihx4yfzblm1k9xr2353b56x33b5-ostui-1.0.3.drv
building '/nix/store/mn6diihx4yfzblm1k9xr2353b56x33b5-ostui-1.0.3.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/7pbmyxm1993w2j9z8jjjxyvks7dibcpl-source
source root is source
Running phase: patchPhase
applying patch /nix/store/1j2rkwvy502vldqksvs7ds6460z52mwj-1.patch
patching file remote/mpmedia_mac.go
Hunk #1 FAILED at 195.
1 out of 1 hunk FAILED -- saving rejects to file remote/mpmedia_mac.go.rej
error: builder for '/nix/store/mn6diihx4yfzblm1k9xr2353b56x33b5-ostui-1.0.3.drv' failed with exit code 1;
       last 8 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/7pbmyxm1993w2j9z8jjjxyvks7dibcpl-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/1j2rkwvy502vldqksvs7ds6460z52mwj-1.patch
       > patching file remote/mpmedia_mac.go
       > Hunk #1 FAILED at 195.
       > 1 out of 1 hunk FAILED -- saving rejects to file remote/mpmedia_mac.go.rej
       For full logs, run 'nix log /nix/store/mn6diihx4yfzblm1k9xr2353b56x33b5-ostui-1.0.3.drv'.
nix log /nix/store/mn6diihx4yfzblm1k9xr2353b56x33b5-ostui-1.0.3.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/mn6diihx4yfzblm1k9xr2353b56x33b5-ostui-1.0.3.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7pbmyxm1993w2j9z8jjjxyvks7dibcpl-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/1j2rkwvy502vldqksvs7ds6460z52mwj-1.patch
patching file remote/mpmedia_mac.go
Hunk #1 FAILED at 195.
1 out of 1 hunk FAILED -- saving rejects to file remote/mpmedia_mac.go.rej
```

From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencascade-occt: move 404-ing src to github
Date: Tue, 23 Dec 2025 01:05:01 +0000
Message-ID: <472228.c3684689106@nixpkgs.nixlore.dev>
In-Reply-To: <472228@nixpkgs.nixlore.dev>
References: <472228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472228#issuecomment-3684689106
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472228
- Attribute: `opencascade-occt`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).opencascade-occt.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/jbzr14z5gj3za4dap02pqdrwny7492ym-source.drv
building '/nix/store/jbzr14z5gj3za4dap02pqdrwny7492ym-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/Open-Cascade-SAS/OCCT/archive/refs/tags/V7_8_1.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 47296k   0 47296k   0     0  8477k     0  --:--:--  0:00:05 --:--:--  9485k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).opencascade-occt'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWGLTF.so
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWIGES.so.7.8.1
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWIGES.so.7.8
opencascade-occt> -- Set non-toolchain portion of runtime path of "/nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWIGES.so.7.8.1" to ""
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWIGES.so
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWOBJ.so.7.8.1
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWOBJ.so.7.8
opencascade-occt> -- Set non-toolchain portion of runtime path of "/nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWOBJ.so.7.8.1" to ""
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWOBJ.so
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWPLY.so.7.8.1
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWPLY.so.7.8
opencascade-occt> -- Set non-toolchain portion of runtime path of "/nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWPLY.so.7.8.1" to ""
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWPLY.so
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWSTEP.so.7.8.1
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWSTEP.so.7.8
opencascade-occt> -- Set non-toolchain portion of runtime path of "/nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWSTEP.so.7.8.1" to ""
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWSTEP.so
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWSTL.so.7.8.1
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWSTL.so.7.8
opencascade-occt> -- Set non-toolchain portion of runtime path of "/nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWSTL.so.7.8.1" to ""
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWSTL.so
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWVRML.so.7.8.1
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWVRML.so.7.8
opencascade-occt> -- Set non-toolchain portion of runtime path of "/nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWVRML.so.7.8.1" to ""
opencascade-occt> -- Installing: /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWVRML.so
opencascade-occt> Running phase: fixupPhase
opencascade-occt> shrinking RPATHs of ELF executables and libraries in /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/bin/ExpToCasExe-7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/bin/DRAWEXE-7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKernel.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKMath.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKG2d.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKG3d.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKGeomBase.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKBRep.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKGeomAlgo.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKTopAlgo.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKPrim.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKBO.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKShHealing.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKBool.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKHLR.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKFillet.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKOffset.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKFeat.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKMesh.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXMesh.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKService.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKV3d.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKOpenGl.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKMeshVS.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKCDF.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKLCAF.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKCAF.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKBinL.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXmlL.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKBin.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXml.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKStdL.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKStd.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKTObj.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKBinTObj.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXmlTObj.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKVCAF.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKDE.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSBase.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKDESTEP.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXCAF.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKDEIGES.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKDESTL.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKDEVRML.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKRWMesh.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKDECascade.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKBinXCAF.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXmlXCAF.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKDEOBJ.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKDEGLTF.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKDEPLY.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKExpress.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKDraw.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKTopTest.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKOpenGlTest.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKViewerTest.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAW.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKDCAF.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXDEDRAW.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKTObjDRAW.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKQADraw.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWDE.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWGLTF.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWIGES.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWOBJ.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWPLY.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWSTEP.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWSTL.so.7.8.1
opencascade-occt> shrinking /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib/libTKXSDRAWVRML.so.7.8.1
opencascade-occt> checking for references to /build/ in /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1...
opencascade-occt> patching script interpreter paths in /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1
opencascade-occt> /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/bin/draw.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
opencascade-occt> stripping (with command strip and flags -S -p) in  /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/lib /nix/store/gpqfbywc21sjlm6y971r9caig605yrjj-opencascade-occt-7.8.1/bin
```

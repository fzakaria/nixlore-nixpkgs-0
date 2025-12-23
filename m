From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paddle2onnx: hardcore pyShortVersion to fix 404
Date: Tue, 23 Dec 2025 03:52:47 +0000
Message-ID: <473486.c3684987427@nixpkgs.nixlore.dev>
In-Reply-To: <473486@nixpkgs.nixlore.dev>
References: <473486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473486#issuecomment-3684987427
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification FAILED

- PR: #473486
- Attribute: `python3Packages.paddle2onnx`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.paddle2onnx.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/nsmrm46ggg3jcydzk0gg6cz8a2ckz80y-paddle2onnx-2.0.1-cp312-cp312-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl.drv
building '/nix/store/nsmrm46ggg3jcydzk0gg6cz8a2ckz80y-paddle2onnx-2.0.1-cp312-cp312-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl.drv'...
paddle2onnx> structuredAttrs is enabled
paddle2onnx> 
paddle2onnx> trying https://files.pythonhosted.org/packages/cp312/p/paddle2onnx/paddle2onnx-2.0.1-cp312-cp312-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl
paddle2onnx>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
paddle2onnx>                                  Dload  Upload   Total   Spent    Left  Speed
paddle2onnx>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
paddle2onnx> 100  3577k 100  3577k   0     0  8226k     0  --:--:-- --:--:-- --:--:--  8226k

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.paddle2onnx'`
- **Status**: Exit Code: 1

Package Build Logs
```
error:
       … while evaluating the attribute 'drvPath'
         at /tmp/nix-shell.GolHkB/.tmpNadmTF/nixpkgs/lib/customisation.nix:446:7:
          445|     // {
          446|       drvPath =
             |       ^
          447|         assert condition;

       … in the condition of the assert statement
         at /tmp/nix-shell.GolHkB/.tmpNadmTF/nixpkgs/lib/customisation.nix:447:9:
          446|       drvPath =
          447|         assert condition;
             |         ^
          448|         drv.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: paddle2onnx-2.0.1 not supported for interpreter python3.13

```

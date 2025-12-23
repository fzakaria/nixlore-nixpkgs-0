From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pyml: fix hash mismatch error
Date: Tue, 23 Dec 2025 03:14:39 +0000
Message-ID: <471233.c3684917981@nixpkgs.nixlore.dev>
In-Reply-To: <471233@nixpkgs.nixlore.dev>
References: <471233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471233#issuecomment-3684917981
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification FAILED

- PR: #471233
- Attribute: `ocamlPackages.pyml`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).ocamlPackages.pyml.src'`
- **Status**: Exit Code: 1

Source Build Logs
```
this derivation will be built:
  /nix/store/l19270vqvz50drvg9zrlqdxijyfmjdzw-source.drv
building '/nix/store/l19270vqvz50drvg9zrlqdxijyfmjdzw-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/ocamllibs/pyml/archive/refs/tags/20231101.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 89039   0 89039   0     0 174626     0  --:--:-- --:--:-- --:--:-- 174626
source> unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/l19270vqvz50drvg9zrlqdxijyfmjdzw-source.drv':
         specified: sha256-WPtmj9EEs7P72OXWJg1syIrbLuh7u4V4W4nyozXmSa0=
            got:    sha256-0Yy5T/S3Npwt0XJmEsdXGg5AXYi9vV9UG9nMSzz/CEc=

```
### Step 2: Build Package

_Skipped because source build failed._

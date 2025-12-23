From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusbsio: 2.1.11 -> 2.2.0
Date: Tue, 23 Dec 2025 02:11:19 +0000
Message-ID: <472993.c3684788927@nixpkgs.nixlore.dev>
In-Reply-To: <472993@nixpkgs.nixlore.dev>
References: <472993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472993#issuecomment-3684788927
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification FAILED

- PR: #472993
- Attribute: `libusbio`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).libusbio.src'`
- **Status**: Exit Code: 1

Source Build Logs
```
error: attribute 'libusbio' missing
       at «string»:1:1:
            1| (import /tmp/nix-shell.cc7sPP/.tmpqsj5zw/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).libusbio.src
             | ^
       Did you mean one of libusbsio, libusb1, libusbgx or libusbp?

```
### Step 2: Build Package

_Skipped because source build failed._

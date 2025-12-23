From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nad-reciever: replace src.rev with src.tag
Date: Tue, 23 Dec 2025 02:44:48 +0000
Message-ID: <473328.c3684849565@nixpkgs.nixlore.dev>
In-Reply-To: <473328@nixpkgs.nixlore.dev>
References: <473328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473328#issuecomment-3684849565
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification FAILED

- PR: #473328
- Attribute: `python3Packages.nad-reciever`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.nad-reciever.src'`
- **Status**: Exit Code: 1

Source Build Logs
```
error:
       … while evaluating the attribute 'python3Packages.nad-reciever.src'
         at /tmp/nix-shell.cc7sPP/.tmptN6NNg/nixpkgs/pkgs/top-level/all-packages.nix:5618:3:
         5617|   python2Packages = dontRecurseIntoAttrs python27Packages;
         5618|   python3Packages = dontRecurseIntoAttrs python313Packages;
             |   ^
         5619|

       error: attribute 'nad-reciever' missing
       at «string»:1:1:
            1| (import /tmp/nix-shell.cc7sPP/.tmptN6NNg/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.nad-reciever.src
             | ^
       Did you mean nad-receiver?

```
### Step 2: Build Package

_Skipped because source build failed._

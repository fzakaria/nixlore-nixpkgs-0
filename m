From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typodermic-free-fonts: 2024-04 -> 2024-12
Date: Tue, 23 Dec 2025 02:53:56 +0000
Message-ID: <472220.c3684865132@nixpkgs.nixlore.dev>
In-Reply-To: <472220@nixpkgs.nixlore.dev>
References: <472220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472220#issuecomment-3684865132
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472220
- Attribute: `typodermic-free-fonts`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).typodermic-free-fonts.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/c9sjmamf51nw5rra6nqwqsw1600gqcxj-source.drv
building '/nix/store/c9sjmamf51nw5rra6nqwqsw1600gqcxj-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://typodermicfonts.com/wp-content/uploads/2024/12/typodermic-free-fonts-2024d.zip
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100  7603k 100  7603k   0     0  7256k     0   0:00:01  0:00:01 --:--:--  7261k
source> unpacking source archive /build/typodermic-free-fonts-2024d.zip

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).typodermic-free-fonts'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/4jp1jq0irvsw3g4kjvla39xw17lp5qfa-typodermic-free-fonts-2024-12.drv'...
typodermic-free-fonts> Running phase: patchPhase
typodermic-free-fonts> Running phase: updateAutotoolsGnuConfigScriptsPhase
typodermic-free-fonts> Running phase: configurePhase
typodermic-free-fonts> no configure script, doing nothing
typodermic-free-fonts> Running phase: buildPhase
typodermic-free-fonts> no Makefile or custom buildPhase, doing nothing
typodermic-free-fonts> Running phase: installPhase
typodermic-free-fonts> Running phase: fixupPhase
typodermic-free-fonts> shrinking RPATHs of ELF executables and libraries in /nix/store/khl0jxyp7g32haglb1lkvp4h139gxayd-typodermic-free-fonts-2024-12
typodermic-free-fonts> checking for references to /build/ in /nix/store/khl0jxyp7g32haglb1lkvp4h139gxayd-typodermic-free-fonts-2024-12...
typodermic-free-fonts> patching script interpreter paths in /nix/store/khl0jxyp7g32haglb1lkvp4h139gxayd-typodermic-free-fonts-2024-12

```

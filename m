From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptabase: 1.75.7 -> 1.81.4
Date: Tue, 23 Dec 2025 00:31:46 +0000
Message-ID: <473016.c3684639966@nixpkgs.nixlore.dev>
In-Reply-To: <473016@nixpkgs.nixlore.dev>
References: <473016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473016#issuecomment-3684639966
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473016
- Attribute: `heptabase`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).heptabase.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/b6x9g83qzwvbvzamklh4xjr2azdkshgk-Heptabase-1.81.4.AppImage.drv
building '/nix/store/b6x9g83qzwvbvzamklh4xjr2azdkshgk-Heptabase-1.81.4.AppImage.drv'...
Heptabase> structuredAttrs is enabled
Heptabase> 
Heptabase> trying https://github.com/heptameta/project-meta/releases/download/v1.81.4/Heptabase-1.81.4.AppImage
Heptabase>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Heptabase>                                  Dload  Upload   Total   Spent    Left  Speed
Heptabase>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
Heptabase> 100 210.8M 100 210.8M   0     0 53988k     0   0:00:03  0:00:03 --:--:-- 62946k

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).heptabase'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/sc899afkwf45nla0rl1cf0cc0aifgcy0-heptabase-1.81.4.drv
building '/nix/store/sc899afkwf45nla0rl1cf0cc0aifgcy0-heptabase-1.81.4.drv'...

```

From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: update osgeo git url
Date: Tue, 13 Jan 2026 13:19:52 +0000
Message-ID: <479676.c3744315983@nixpkgs.nixlore.dev>
In-Reply-To: <479676@nixpkgs.nixlore.dev>
References: <479676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479676#issuecomment-3744315983
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #479676
- Attribute: `librttopo.src`
- System: `x86_64-linux`

### Step 1: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /tmp/nix-shell.B4ujpx/.tmpvIYdvu/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).librttopo.src' (+ --rebuild if cached)`
- **Status**: Exit Code: 0

Package Build Logs
```

--- Running --rebuild to verify cached package ---
checking outputs of '/nix/store/36chj8f12jqdlgv120wwnisfn3cwkl0f-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://git.osgeo.org/rttopo/librttopo/archive/librttopo-1.1.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100   154 100   154   0     0   384     0  --:--:-- --:--:-- --:--:--   384
source> 100 301270 100 301270   0     0 243136     0   0:00:01  0:00:01 --:--:-- 948613
source> unpacking source archive /build/download.tar.gz

```
